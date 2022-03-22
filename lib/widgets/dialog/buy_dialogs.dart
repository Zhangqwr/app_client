import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:flutter/cupertino.dart';

import 'app_dialog.dart';

/// 支付成功后的弹窗
presentPaySuccessDialog(BuildContext context, {VoidCallback? onConfirm}) {
  AppDialog(
    title: '支付成功',
    contentWidgets: [
      const Center(
        child: Text(
          '向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: '发起报价',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}

/// 发送报价成功弹窗
presentSendOfferSuccessDialog(BuildContext context,
    {VoidCallback? onCancel, VoidCallback? onConfirm}) {
  AppDialog(
    title: '报价发送成功',
    contentWidgets: [
      const Center(
        child: Text(
          '请等待卖家回应报价，后续无需再确认。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        title: '关闭',
        onTap: onCancel,
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}

/// 发送报价成功弹窗
presentBuyFailDialog(BuildContext context,
    {String? title, VoidCallback? onCancel, VoidCallback? onConfirm}) {
  AppDialog(
    title: title ?? '报价发送失败',
    contentWidgets: [
      const Center(
        child: Text(
          '请前往购买记录查看订单失败原因，支付金额已原路退回。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        title: '关闭',
        onTap: onCancel,
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}

/// 库存上限
presentInventoryFullDialog(BuildContext context) {
  AppDialog(
    title: '操作失败',
    contentWidgets: [
      const Center(
        child: Text(
          'steam csgo库存已达上限，请先清理库存后再进行购买。（清理后请前往饰品上架页面刷新库存）',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
    ],
  ).present(context);
}

/// 存在太多订单弹窗
presentTooMuchOrderDialog(BuildContext context) {
  AppDialog(
    title: '购买失败',
    contentWidgets: [
      const Center(
        child: Text(
          '当前存在购买订单过多，请稍后再试。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
    ],
  ).present(context);
}

/// 存在太多待发送报价弹窗
presentTooMuchTradeOfferDialog(BuildContext context) {
  AppDialog(
    title: '购买失败',
    contentWidgets: [
      const Center(
        child: Text(
          '当前等待报价订单过多，无法发起新的购买订单。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: '发起报价',
        onTap: () {
          Navigator.of(context).pop();
          context.router.pushNamed(BuyOrderWaitingSendTradePage.routeName);
        },
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: () {
          Navigator.of(context).pop();
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
    ],
  ).present(context);
}

/// 存在太多待支付弹窗
presentTooMuchWaitingPayDialog(BuildContext context) {
  AppDialog(
    title: '购买失败',
    contentWidgets: [
      const Center(
        child: Text(
          '当前购买待支付订单过多，无法发起新的购买订单。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: () {
          Navigator.of(context).pop();
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
    ],
  ).present(context);
}

/// 一个饰品太多求购
presentAccessoryTooMuchWantDialog(BuildContext context) {
  AppDialog(
    title: '发起求购失败',
    contentWidgets: [
      const Center(
        child: Text(
          '饰品最多存在一个求购订单，请先终止后再发起新的求购订单。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop();
        },
      ),
      AppDialogAction.confirm(
        title: '查看求购',
        onTap: () {
          Navigator.of(context).pop();
          context.router.pushNamed(RouteName.myWantTabs);
        },
      ),
    ],
  ).present(context);
}
