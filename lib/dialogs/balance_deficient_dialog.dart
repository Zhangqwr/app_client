import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 余额不足弹窗
Future<DialogPopValue?> presentBalanceDeficientDialog(BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: S.current.balanceNotEnough,
    contentWidgets: [
      Center(
        child: Text(
          S.current.operationFailPleaseRecharge,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.of(context).pop(DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.goRecharge,
        onTap: () {
          Navigator.of(context)
              .pop(DialogPopValueNavigate(routeName: RouteName.myWallet));
          // context.router.pushNamed(RouteName.myWallet);
        },
      ),
    ],
  ).present(context);
}
