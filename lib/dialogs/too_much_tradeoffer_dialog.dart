import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 存在太多待发送报价弹窗
Future<DialogPopValue?> presentTooMuchTradeOfferDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: S.current.buyError,
    contentWidgets: [
      Center(
        child: Text(
          S.current.tooMuchOrderWaitingSendTrade,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: S.current.sendOffer,
        onTap: () {
          Navigator.of(context).pop(DialogPopValueNavigate(
              routeName: BuyOrderWaitingSendTradePage.routeName));
          context.router.pushNamed(BuyOrderWaitingSendTradePage.routeName);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookOrder,
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: BuyOrderPage.routeName));
          context.router.pushNamed(BuyOrderPage.routeName);
        },
      ),
    ],
  ).present(context);
}
