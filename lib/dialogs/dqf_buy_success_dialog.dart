import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentDQFBuySuccessDialog(
  BuildContext context,
) {
  return AppDialog<bool>(
    title: S.current.buySuc,
    content: S.current.dqfBuySuccessMessage,
    actions: [
      AppDialogAction.confirm(onTap: () {
        AppDialog.dismiss(context, true);
      }),
    ],
  ).present(context);
}
