import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routes_order.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 存在太多待支付弹窗
Future<DialogPopValue?> presentTooMuchWaitingPayDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: S.current.buyError,
    contentWidgets: [
      Center(
        child: Text(
          S.current.tooMuchOrderWaitingPay,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.border(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          Navigator.of(context).pop(DialogPopValueOk());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookOrder,
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: OrderRoutesName.buyOrder));
          context.router.pushNamed(OrderRoutesName.buyOrder);
        },
      ),
    ],
  ).present(context);
}
