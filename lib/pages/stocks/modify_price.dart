import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/button/positive_button.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ModifyPricePageSuccessCallback = void Function();

// 饰品改价页面
class ModifyPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  ModifyPricePage({Key? key, required this.items}) : super(key: key);

  /// item 和 TextEditingController 容器
  late final _controllerPocket =
      KeyValuePocket<num, TextEditingController>(builder: (key) {
    final data = items[key.toInt()];
    final ret = TextEditingController()
      ..text = (data.offer != null ? data.offer.toString() : '');
    ret.addListener(() {
      _onTextEditingControllerChanged(ret, forItem: data);
    });
    return ret;
  });

  /// 价值统计
  late final BehaviorSubject<CountValueData> _statistics =
      BehaviorSubject<CountValueData>.seeded(CountValueData(
          count: items.length,
          value: items
              .map((e) => e.offer ?? 0)
              .reduce((value, element) => value + element)));

  _onTextEditingControllerChanged(TextEditingController controller,
      {required ModifyPriceStockDate forItem}) {
    try {
      // Log.d('value changed $value');
      forItem.offer = double.parse(controller.text.trimCurrencySymbol());
    } catch (e) {
      forItem.offer = null;
    }
    _updateStatistics();
  }

  _updateStatistics() {
    double total = 0;
    _controllerPocket.perform(task: (key, value) {
      final text = value.text.trimCurrencySymbol();
      total += text.isEmpty ? 0 : double.parse(text);
    });
    _statistics.value = _statistics.value.copyWith(value: total);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: buildAppbarTitle(S.current.goodsChangePrice),
        actions: [
          buildAppbarTextAction(
            title: S.current.oneKeyFixPrice,
            action: () {
              /// 获取一遍，避免没有展示的条目没有创建TextEditingController
              _controllerPocket.getValues(
                byKeys: List<num>.generate(items.length, (index) => index),
              );
              _controllerPocket.perform(
                task: (key, value) {
                  final item = items[key.toInt()];
                  value.text =
                      item.price.toStringAsFixed(2).insertSymbolAtStart();
                  item.offer = item.price;
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Flexible(
            child: ListView.separated(
              itemBuilder: (BuildContext context, int index) {
                final data = items[index];
                return ModifyPriceStock(
                  data: data,
                  enableComment: false,
                  priceController: _controllerPocket.getValue(byKey: index),
                );
              },
              itemCount: items.length,
              separatorBuilder: (BuildContext context, int index) {
                return const Divider(
                  height: 1,
                );
              },
            ),
          ),
          SafeAreaBar(
            color: AppColors.appBackground,
            children: [
              const Divider(
                height: 1,
              ),
              Container(
                height: Dimens.toolbarHeight,
                padding: const EdgeInsets.symmetric(horizontal: Dimens.gap15),
                child: Row(
                  children: [
                    CountValue(
                      data: _statistics,
                    ),
                    const Spacer(),
                    PositiveButton(
                      text: S.current.confirmChangePrice,
                      onPressed: () {
                        if (!_checkConfirmCondition()) {
                          toastInfo(S.current.pleaseConfirmAllPrice);
                          return;
                        }
                        _presentConfirmDialog(context);
                      },
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 检查上架前的条件是否满足
  bool _checkConfirmCondition() {
    return items.where((element) => element.offer == null).isEmpty;
  }

  _presentConfirmDialog(BuildContext context) {
    /// 收起键盘，避免Dialog消失时键盘再次弹起
    FocusScope.of(context).requestFocus(FocusNode());
    AppDialog(
      title: S.current.toTheShelvesConfirm,
      barrierDismissible: false,
      contentWidgets: [
        AppDialogStatisticItem(
            title: S.current.number,
            detail: '{${items.length.toString()}} ${S.current.piece}'),
        AppDialogStatisticItem(
            title:
                '${S.current.serviceCharge}（${ConfigStore.instance.sellRateByPercent}）',
            detail:
                '{${Calculator.calcSellFee(items.map((e) => e.offer!).toList(growable: false)).stringValue.insertSymbolAtStart()}}'),
        AppDialogStatisticItem(
            title: S.current.realIncome,
            detail:
                '{${Calculator.calcSellEarnings(items.map((e) => e.offer!).toList(growable: false)).stringValue.insertSymbolAtStart()}}'),
      ],
      actions: [
        AppDialogAction.cancel(
          enabled: _dialogActionEnabled,
          onTap: () {
            Navigator.pop(context);
          },
        ),
        AppDialogAction.confirm(
          dynamicContent: _confirmActionContent,
          onTap: () async {
            if (_dialogActionEnabled.value == false) {
              return;
            }
            try {
              _dialogActionEnabled.add(false);
              _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

              /// 确认改价数据
              final data = items.map(
                (e) => MarketModifyPrice((m) {
                  m
                    ..id = e.id
                    ..price = e.offer.toString();
                }),
              );

              final response = await BaseNetWork.instance.openapi
                  .getMarketApi()
                  .itemsModifyPrice(
                marketsModifyPrice: MarketsModifyPrice((m) {
                  m.data = ListBuilder<MarketModifyPrice>(data);
                }),
              );

              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? S.current.unknownError);
                return;
              }

              /// 请求成功，业务失败
              else if (response.data!.code != 0) {
                toastInfo(response.data!.msg!);
                return;
              }
              Navigator.pop(context);
              _presentSuccessDialog(context, response.data!.data!);
            } catch (e) {
              toastInfo(e.toString());
              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
            }
          },
        ),
      ],
    ).present(context).then((value) {});
  }

  _presentSuccessDialog(BuildContext context, int successCount) {
    AppDialog(
      title: S.current.commonBtnTitleChangePrice,
      content: S.current.changePriceResultNumberNotice(
          successCount, items.length - successCount),
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: S.current.close,
          onTap: () => Navigator.pop(context),
        )
      ],
    ).present(context).then(
      (value) {
        // 发送改价成功的通知
        List<int> marketIds = [];
        for (var element in items) {
          final id = element.id;
          if (id != null) {
            marketIds.add(id);
          }
        }
        if (marketIds.isNotEmpty) {
          eventBusUtil.emit(ModifyPriceEvent(marketIds));
        }
        context.router.pop();
      },
    );
  }
}
