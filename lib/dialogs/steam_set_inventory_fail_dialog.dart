import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 公开库存失败
Future<bool?> presentSteamSetInventoryFailDialog(BuildContext context) {
  return AppDialog<bool>.failed(
    content:
        '${S.current.openInventoryVisibleFail}, ${S.current.pleaseOperationManual}',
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
