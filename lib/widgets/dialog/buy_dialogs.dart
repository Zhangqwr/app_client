import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

import 'app_dialog.dart';

/// 支付成功后的弹窗
presentPaySuccessDialog(BuildContext context, {VoidCallback? onConfirm}) {
  AppDialog(
    title: S.current.paymentSuccessful,
    contentWidgets: [
      Center(
        child: Text(
          S.current.paySucSendOfferNotice,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: S.current.sendTradeOffer,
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
Future<bool?> presentInventoryFullDialog(BuildContext context) {
  return AppDialog<bool?>(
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
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}

/// 存在太多订单弹窗
Future<bool?> presentTooMuchOrderDialog(BuildContext context) {
  return AppDialog<bool?>(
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
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}

/// 存在太多待发送报价弹窗
Future<DialogPopValue?> presentTooMuchTradeOfferDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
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
          Navigator.of(context).pop(DialogPopValueNavigate(
              routeName: BuyOrderWaitingSendTradePage.routeName));
          context.router.pushNamed(BuyOrderWaitingSendTradePage.routeName);
        },
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: BuyOrderPage.routeName));
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
    ],
  ).present(context);
}

/// 存在太多待支付弹窗
Future<DialogPopValue?> presentTooMuchWaitingPayDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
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
          Navigator.of(context).pop(DialogPopValueOk());
        },
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: BuyOrderPage.routeName));
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
    ],
  ).present(context);
}
