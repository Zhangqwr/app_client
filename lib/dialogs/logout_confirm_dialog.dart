import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentLogoutConfirmDialog(BuildContext context) {
  return AppDialog<bool>(
    barrierDismissible: false,
    title: 'CS2GO',
    content: S.of(context).sureLogOut,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          AppDialog.dismissOf(context, result: false);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismissOf(context, result: true);
        },
      ),
    ],
  ).present(context);
}
