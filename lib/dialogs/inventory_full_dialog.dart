import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 库存上限
Future<bool?> presentInventoryFullDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: S.current.inventoryFull,
    contentWidgets: [
      Center(
        child: Text(
          S.current.csgoInventoryFullPleaseCleanFirst,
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
