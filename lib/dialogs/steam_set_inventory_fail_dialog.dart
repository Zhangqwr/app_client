import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 公开库存失败
Future<bool?> presentSteamSetInventoryFailDialog(BuildContext context) {
  return AppDialog<bool>(
    content: '设置库存公开失败，请手动设置',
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
