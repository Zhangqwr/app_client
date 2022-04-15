import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 存在太多订单弹窗
Future<bool?> presentTooMuchOrderDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: S.current.buyError,
    contentWidgets: [
      Center(
        child: Text(
          S.current.tooMuchBuyOrderPleaseTryAgainLater,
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
