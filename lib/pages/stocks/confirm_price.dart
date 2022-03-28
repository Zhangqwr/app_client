import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/num.dart';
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
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/button/positive_button.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ConfirmPricePageSuccessCallback = void Function();

class ConfirmPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ConfirmPricePageSuccessCallback? onSuccess;

  ConfirmPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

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
      BehaviorSubject<CountValueData>.seeded(
          CountValueData(count: items.length, value: 0));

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
      total += value.text.isEmpty
          ? 0
          : double.parse(value.text.trimCurrencySymbol());
    });
    _statistics.value = _statistics.value.copyWith(value: total);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
          backgroundColor: AppColors.appBackground,
          appBar: AppBar(
            title: buildAppbarTitle(S.current.goodsToTheShelves),
            actions: [
              buildAppbarTextAction(
                  title: S.current.oneKeyFixPrice,
                  action: () {
                    /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                    _controllerPocket.getValues(
                      byKeys:
                          List<num>.generate(items.length, (index) => index),
                    );
                    _controllerPocket.perform(
                      task: (key, value) {
                        final item = items[key.toInt()];
                        value.text = item.price.toMoneyAsSymbol();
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: Dimens.gap15),
                    child: Row(
                      children: [
                        CountValue(
                          data: _statistics,
                        ),
                        const Spacer(),
                        PositiveButton(
                          text: S.current.toTheShelves,
                          onPressed: () async {
                            final ret = await RequirementLocalChecker.only(
                              context,
                              items: [RequirementItem.shop],
                            ).check();
                            if (!ret) {
                              return;
                            }
                            if (!_checkConfirmCondition()) {
                              toastInfo(S.current.pleaseConfirmAllPrice);
                              return;
                            }
                            _presentConfirmDialog(context);
                            // _presentSuccessDialog(context);
                          },
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        onWillPop: () async {
          for (var element in items) {
            element
              ..offer = null
              ..comment = null;
          }
          return true;
        });
  }

  /// 检查上架前的条件是否满足
  bool _checkConfirmCondition() {
    return items.where((element) => element.offer == null).isEmpty;
  }

  _presentConfirmDialog(BuildContext context) {
    /// 收起键盘，避免Dialog消失时键盘再次弹起
    FocusScope.of(context).requestFocus(FocusNode());
    AppDialog(
      barrierDismissible: false,
      title: S.current.toTheShelvesConfirm,
      contentWidgets: [
        Row(
          children: [
            _buildConfirmTitle(S.current.number),
            const Spacer(),
            RichTextBuilder.build('{${items.length}} ${S.current.piece}'),
          ],
        ),
        Row(
          children: [
            _buildConfirmTitle(
                '${S.current.serviceCharge}（${ConfigStore.instance.sellRateByPercent}）'),
            const Spacer(),
            RichTextBuilder.build(
                '{${Calculator.calcSellFee(items.map((e) => e.offer!).toList(growable: false)).stringValue.toMoneyAsSymbol()}}'),
          ],
        ),
        Row(
          children: [
            _buildConfirmTitle(S.current.realIncome),
            const Spacer(),
            RichTextBuilder.build(
                '{${Calculator.calcSellEarnings(items.map((e) => e.offer!).toList(growable: false)).stringValue.toMoneyAsSymbol()}}'),
          ],
        ),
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
            try {
              if (_dialogActionEnabled.value == false) {
                return;
              }

              _dialogActionEnabled.add(false);
              _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

              /// 确认上架数据
              final data = items.map(
                (item) => MarketIn((m) {
                  m
                    ..appId = item.appId
                    ..assetId = item.assetId
                    ..price = item.offer.toString();
                }),
              );
              final response = await getOpenapi().getMarketApi().marketOnSells(
                    marketsIn:
                        MarketsIn((b) => b..data = ListBuilder<MarketIn>(data)),
                  );

              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? S.current.unknownError);
                return;
              }

              /// 业务逻辑
              int code = response.data!.code!;
              if (code == 0) {
                Navigator.pop(context);
                _presentSuccessDialog(context, response.data!.data!);
                return;
              }

              /// 先校验steam信息
              bool valid = await RequirementResponseChecker.steam(
                context,
                response: response,
                beforeProcessing: () {
                  /// 在steam弹窗之前，关闭当前弹窗
                  Navigator.pop(context);
                },
              ).check();

              /// Steam校验通过，其他错误直接提示
              if (valid) {
                toastInfo(response.data!.msg!);
              }
            } catch (e) {
              toastInfo(e.toString());
              _dialogActionEnabled.add(true);
              _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
            }
          },
        ),
      ],
    ).present(context);
  }

  _presentSuccessDialog(BuildContext context, int successCount) {
    AppDialog(
      title: S.current.toTheShelves,
      content: S.current.toTheShelvesResultNumberNotice(
          successCount, (items.length - successCount)),
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: S.current.close,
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

  /// 构建确认条目的标题。如数量、手续费、实际收入
  Widget _buildConfirmTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        color: Color(0xFF333333),
        height: 1.5,
      ),
    );
  }
}
