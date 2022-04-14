import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 公开库存成功
Future<bool?> presentSteamSetInventorySuccessDialog(BuildContext context) {
  return AppDialog<bool>.successful(
    content: S.current.openInventoryVisibleSuccess,
    actions: [
      AppDialogAction.confirm(
        onTap: () => AppDialog.dismissOf(
          context,
          result: true,
        ),
      ),
    ],
  ).present(context);
}
