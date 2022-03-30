import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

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
