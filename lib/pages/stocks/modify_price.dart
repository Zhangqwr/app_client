import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ModifyPricePageSuccessCallback = void Function();

class ModifyPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ModifyPricePageSuccessCallback? onSuccess;
  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  ModifyPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  /// item 和 TextEditingController 容器
  late final _controllerPocket =
      KeyValuePocket<num, TextEditingController>(builder: (key) {
    final data = items[key.toInt()];
    return TextEditingController()
      ..text = (data.offer != null ? data.offer.toString() : '')
      ..addListener(_updateStatistics);
  });

  /// 价值统计
  late final BehaviorSubject<CountValueData> _statistics =
      BehaviorSubject<CountValueData>.seeded(CountValueData(
          count: items.length,
          value: items
              .map((e) => e.offer ?? 0)
              .reduce((value, element) => value + element)));

  _updateStatistics() {
    double total = 0;
    _controllerPocket.perform(task: (key, value) {
      final text = value.text.trimCurrencyIdentifier();
      total += text.isEmpty ? 0 : double.parse(text);
    });
    _statistics.value = _statistics.value.copyWith(value: total);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: buildAppbarTitle('饰品改价'),
        actions: [
          buildAppbarTextAction(
              title: '一键定价',
              action: () {
                /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                _controllerPocket.getValues(
                  byKeys: List<num>.generate(items.length, (index) => index),
                );
                _controllerPocket.perform(
                  task: (key, value) {
                    final item = items[key.toInt()];
                    value.text = item.price.toString();
                    item.offer = item.price;
                  },
                );
              }),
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
                    buildConfirmButton(
                      text: '确认改价',
                      onPressed: () {
                        if (!_checkConfirmCondition()) {
                          toastInfo('请确认全部价格');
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
      title: '上架确认',
      barrierDismissible: false,
      contentWidgets: [
        AppDialogStatisticItem(
            title: '数量', detail: '{${items.length.toString()}} 件'),
        AppDialogStatisticItem(
            title: '手续费（${ConfigStore.instance.sellRateByPercent}）',
            detail:
                '{${Calculator.calcSellFee(items.map((e) => e.offer!).toList(growable: false)).stringValue}} 件'),
        AppDialogStatisticItem(
            title: '实际收入',
            detail:
                '{${Calculator.calcSellEarnings(items.map((e) => e.offer!).toList(growable: false)).stringValue}} 件'),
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

              final response =
                  await getOpenapi().getMarketApi().itemsModifyPrice(
                marketsModifyPrice: MarketsModifyPrice((m) {
                  m.data = ListBuilder<MarketModifyPrice>(data);
                }),
              );

              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? '未知网络错误');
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
      title: '改价',
      content: ' 成功改价 {$successCount} 件, 失败 {${items.length - successCount}} 件',
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: '关闭',
          onTap: () => Navigator.pop(context),
        )
      ],
    ).present(context).then(
      (value) {
        if (onSuccess != null) {
          onSuccess!();
        }
        context.router.pop();
      },
    );
  }
}
