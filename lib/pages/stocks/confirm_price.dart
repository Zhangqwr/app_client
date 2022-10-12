import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/dialogs/inventory_online_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_fail_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_success_dialog.dart';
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
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ConfirmPricePageSuccessCallback = void Function();

// 饰品上架页面
class ConfirmPricePage extends StatelessWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ConfirmPricePageSuccessCallback? onSuccess;

  ConfirmPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());
  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  /// 盛放所有物品上输入框的TextEditingController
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

  /// 盛放所有物品上输入框的FocusNode
  late final _focusNodesPocket = KeyValuePocket<num, FocusNode>(builder: (key) {
    final data = items[key.toInt()];
    final focusNode = FocusNode();
    focusNode.addListener(() {
      // 打点：定价页点击价格输入框，获取焦点时
      if (focusNode.hasFocus) {
        EventTrackerInventory.clickConfirmPriceItemInput(data.price);
      }
    });
    return focusNode;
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
          appBar: AppBar(
            centerTitle: true,
            leading: const CustomBackButton(),
            title: buildAppbarTitle(S.current.goodsToTheShelves),
            actions: [
              buildAppbarTextAction(
                  title: S.current.oneKeyFixPrice,
                  action: () {
                    // 打点：一键定价
                    EventTrackerInventory.clickArriveOneKeySetPriceBtn(
                        items.length);

                    /// 获取一遍，避免没有展示的条目没有创建TextEditingController
                    _controllerPocket.getValues(
                      byKeys:
                          List<num>.generate(items.length, (index) => index),
                    );
                    _controllerPocket.perform(
                      task: (key, value) {
                        final item = items[key.toInt()];
                        value.text =
                            item.price.toStringAsFixed(2).insertSymbolAtStart();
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
                      priceFocusNode: _focusNodesPocket.getValue(byKey: index),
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
              // 底部工具栏
              SafeAreaBar(
                color: Colors.white,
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
                          enableCount: false,
                          data: _statistics,
                        ),
                        const Spacer(),
                        // 上架按钮
                        AppButton.positive(
                          height: 37,
                          padding: AppButton.defaultHorizontal,
                          alignment: Alignment.center,
                          text: S.current.toTheShelves + "(${items.length})",
                          onPressed: () {
                            _onInventoryOnlineClick(context);
                          },
                        ),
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

  /// 上架按钮点击动作
  _onInventoryOnlineClick(BuildContext context) async {
    // 打点：点击上架
    EventTrackerInventory.clickConfirmPricePageArriveBtn();

    /// 收起键盘，避免Dialog消失时键盘再次弹起
    await context.hideKeyboard();

    /// 价格没有填写
    if (items.any((element) => element.offer == null)) {
      toastInfo(S.current.pleaseConfirmAllPrice);
      return;
    }
    final checker = RequirementChecker.only(items: [
      RequirementItem.account,
      RequirementItem.shop,
    ]);
    if (checker.isHeavy()) {
      context.showLoading();
    }
    final anyChecker = await checker.check();
    if (checker.isHeavy()) {
      context.hideLoading();
    }
    if (anyChecker != null) {
      anyChecker.process(context, BusinessTypeEnum.sell);
      return;
    }
    _presentConfirmDialog(context);
  }

  _presentConfirmDialog(BuildContext context) async {
    presentInventoryOnlineConfirmDialog(
      context,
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

          /// 确认上架数据
          final data = items.map(
            (item) => AppAssetIn((m) {
              m
                ..appAsset = item.appAsset
                ..price = item.offer.toString();
            }),
          );
          final response = await BaseNetWork.instance.openapi
              .getMarketApi()
              .marketOnSells(
                appAssetsIn:
                    AppAssetsIn((b) => b..data = ListBuilder<AppAssetIn>(data)),
              );

          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());

          int code = response.data!.code!;
          if (code != 0) {
            final checker = RequirementChecker.only(items: [
              RequirementItem.account,
              RequirementItem.shop,
              RequirementItem.steamCookie,
              RequirementItem.steamAllInfo,
              RequirementItem.steamGuard,
            ]);
            final anyChecker = await checker.check(response: response);
            if (anyChecker != null) {
              // 上报上架失败原因
              EventTrackerInventory.confirmPricePageArriveFail(
                  reason: anyChecker.eventTrackerReason);
              final ret =
                  await anyChecker.process(context, BusinessTypeEnum.sell);
              if (anyChecker is SteamCookieChecker && ret is DialogPopValueOk) {
                context.router.pushNamed(RouteName.steamUpdateCookie);
              }
            } else {
              presentInventoryOnlineFailDialog(context);
            }
            return;
          }
          AppDialog.dismiss(context);

          // 展示上架结果
          final successCount = response.data!.data!;
          // 打点：上报上架结果
          EventTrackerInventory.confirmPricePageArriveResult(successCount == 0
              ? '失败'
              : (successCount == items.length ? '成功' : '部分成功'));
          await presentInventoryOnlineSuccessDialog(
            context,
            successCount: successCount,
            items: items,
          );
          onSuccess?.call();
          context.router.pop();
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );
  }
}
