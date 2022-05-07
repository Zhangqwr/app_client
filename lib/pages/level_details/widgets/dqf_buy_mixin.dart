import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/dialogs/dqf_buy_success_dialog.dart';
import 'package:cs2go_app/dialogs/pay_fail_dialog.dart';
import 'package:cs2go_app/events/buy_success_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

mixin DQFBuyMixin<T extends StatefulWidget> on State<T> {
  buyDQFMarket(Market market) async {
    /// 校验本地购买条件
    final checker = RequirementChecker.only(items: [
      RequirementItem.login,
      RequirementItem.account,
      RequirementItem.buy,
    ])
      ..concat([
        BalanceChecker(required: market.sellPrice.toDouble()),
      ]);
    final anyChecker = await checker.check();
    if (anyChecker != null) {
      final ret = await anyChecker.process(context);
      if (anyChecker is BalanceChecker && ret is DialogPopValueNavigate) {
        EventTrackerBuy.payPanelRecharge(PageNameEnum.spuDetail);
        context.router.pushNamed(RouteName.myWallet);
      }
      return;
    }
    context.showLoading();
    try {
      final buyResp =
          await BaseNetWork.instance.openapiLongTime.getMarketApi().dQFBuy(
        dQFBuy: DQFBuy((i) {
          i.price = market.sellPrice.toString();
          i.marketHashName = market.marketHashName;
        }),
      );
      context.hideLoading();
      if (buyResp.data!.code != 0) {
        /// 校验特殊错误类型
        final checker = RequirementChecker.only(
          items: [
            RequirementItem.account,
            RequirementItem.buy,
            RequirementItem.balance,
            RequirementItem.marketNotExist,
            RequirementItem.steamCookie,
            RequirementItem.inventoryBuffer,
            RequirementItem.steamInventoryPublic,
            RequirementItem.orderCountBuffer,
            RequirementItem.tradeOfferBuffer,
            RequirementItem.waitingPayBuffer,
          ],
        );
        final anyChecker = await checker.check(response: buyResp);
        if (anyChecker != null) {
          final ret = await anyChecker.process(context);
          if (anyChecker is BalanceChecker && ret is DialogPopValueNavigate) {
            EventTrackerBuy.payPanelRecharge(PageNameEnum.spuDetail);
            context.router.pushNamed(RouteName.myWallet);
          }
          return;
        }

        /// 其他错误默认弹窗
        presentBuyFailDialog(
          context,
          onConfirm: () {
            /// 关闭当前弹窗
            AppDialog.dismiss(context);
          },
        );
        return;
      }
      eventBusUtil.emit(BuySuccessEvent(
          appAsset: market.appAsset, orderId: buyResp.data!.data!));
      await presentDQFBuySuccessDialog(context);
      context.router.pop();
      Log.d(buyResp.data!.data!.toString());
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
    }
  }
}
