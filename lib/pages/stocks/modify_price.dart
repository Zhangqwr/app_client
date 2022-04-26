import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/dialogs/inventory_change_price_success_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_confirm_dialog.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/key_value_pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

import '../../models/view_model/user_model.dart';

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
    var user = context.read<UserModel>();
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        leading: const CustomBackButton(),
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
                  value.text = item.price
                      .toStringAsFixed(2)
                      .insertSymbolAtStart('', user.currency());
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
            color: AppColors.colorFFF,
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
                      enableCount: false,
                      data: _statistics,
                    ),
                    const Spacer(),
                    AppButton.positive(
                      height: 37,
                      padding: AppButton.defaultHorizontal,
                      alignment: Alignment.center,
                      text: S.current.confirmChangePrice + "（${items.length}）",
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

  _presentConfirmDialog(BuildContext context) async {
    /// 收起键盘，避免Dialog消失时键盘再次弹起
    await context.hideKeyboard();

    presentInventoryOnlineConfirmDialog(
      context,
      title: S.current.confirmChangePrice,
      items: items,
      cancelEnabled: _dialogActionEnabled,
      confirmContent: _confirmActionContent,
      onConfirm: () async {
        if (_dialogActionEnabled.value == false) {
          return;
        }
        try {
          _dialogActionEnabled.add(false);
          _confirmActionContent.add(AppDialogAction.buildLoadingWidget());

          /// 确认改价数据
          final data = items.map(
            (e) => AppAssetModifyPrice((m) {
              m
                ..appAsset = e.appAsset
                ..price = e.offer.toString();
            }),
          );

          final response = await BaseNetWork.instance.openapi
              .getMarketApi()
              .itemsModifyPrice(
            appAssetsModifyPrice: AppAssetsModifyPrice((m) {
              m.data = ListBuilder<AppAssetModifyPrice>(data);
            }),
          );

          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

          /// 请求成功，业务失败
          if (response.data!.code != 0) {
            toastInfo(response.data!.msg!);
            return;
          }
          AppDialog.dismiss(context);
          _presentSuccessDialog(context, response.data!.data!);
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );
  }

  _presentSuccessDialog(BuildContext context, int successCount) async {
    await presentInventoryChangePriceSuccessDialog(
      context,
      success: successCount,
      expect: items.length,
    );

    List<String> appAssets = [];
    for (var element in items) {
      final id = element.appAsset;
      appAssets.add(id);
    }
    if (appAssets.isNotEmpty) {
      eventBusUtil.emit(ModifyPriceEvent(appAssets));
    }
    context.router.pop();
  }
}
