import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/business_type.dart';
import 'package:cs2go_app/dialogs/inventory_online_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_fail_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_online_success_dialog.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/price_resolver.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ConfirmPricePageSuccessCallback = void Function();

// 饰品上架页面
class ConfirmPricePage extends StatefulWidget
    with AppbarBuilder, StocksBuilder {
  final List<ModifyPriceStockDate> items;
  final ConfirmPricePageSuccessCallback? onSuccess;

  ConfirmPricePage({Key? key, required this.items, this.onSuccess})
      : super(key: key);

  @override
  State<ConfirmPricePage> createState() => _ConfirmPricePageState();
}

class _ConfirmPricePageState extends State<ConfirmPricePage> {
  final _confirmActionContent =
      BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget());

  final _dialogActionEnabled = BehaviorSubject<bool>.seeded(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: const CustomBackButton(),
        title: widget.buildAppbarTitle(S.current.goodsToTheShelves),
      ),
      body: PriceResolver(
        items: widget.items,
        confirmText: S.current.confirmSell,
        onConfirm: () {
          _onInventoryOnlineClick(context);
        },
      ),
    );
  }

  /// 上架按钮点击动作
  _onInventoryOnlineClick(BuildContext context) async {
    // 打点：点击上架
    EventTrackerInventory.clickConfirmPricePageArriveBtn();

    final checker = RequirementChecker.only(items: [
      RequirementItem.account,
      RequirementItem.shop,
    ])
      ..concat([
        SellStickerChecker(),
      ]);
    if (checker.isHeavy()) {
      context.showLoading();
    }
    final anyChecker = await checker.check();
    if (checker.isHeavy()) {
      context.hideLoading();
    }
    if (anyChecker != null) {
      final ret = await anyChecker.process(context, BusinessTypeEnum.sell);
      if (anyChecker is SellStickerChecker && ret == true) {
        _presentConfirmDialog(context);
      }
      return;
    }
    _presentConfirmDialog(context);
  }

  _presentConfirmDialog(BuildContext context) async {
    presentInventoryOnlineConfirmDialog(
      context,
      items: widget.items,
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
          final data = widget.items.map(
            (item) => AppAssetIn((m) {
              m
                ..appAsset = item.appAsset
                ..price = item.offer.toString();
            }),
          );
          final response = await BaseNetWork.instance.openapi
              .getMarketApi()
              .marketOnSells2(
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
          final successCount =
              widget.items.length - response.data!.data!.length;
          // 打点：上报上架结果
          EventTrackerInventory.confirmPricePageArriveResult(successCount == 0
              ? '失败'
              : (successCount == widget.items.length ? '成功' : '部分成功'));

          /// 全部成功直接提示弹窗
          if (successCount == widget.items.length) {
            await presentInventoryOnlineSuccessDialog(
              context,
              successCount: successCount,
              items: widget.items,
            );
            widget.onSuccess?.call();
            context.router.pop();
          } else {
            /// 部分成功显示失败的原因
            response.data!.data!.forEach((p0) {
              widget.items
                  .firstWhere((element) => element.appAsset == p0.id)
                  .failReason = p0.msg;
            });
            // widget.items.forEach((element) {
            //   element.failReason = "测试的错误原因";
            // });
            setState(() {});
            if (successCount > 0) {
              widget.onSuccess?.call();
            }
          }
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionEnabled.add(true);
          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );
  }
}
