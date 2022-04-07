import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentSteamUnTradAbleDialog(
  BuildContext context, {
  String? title,
}) {
  return AppDialog<bool>(
    title: title ?? S.current.mineMenuItemTitleShopSet,
    content: S.current.steamUnTradableShowMsg,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismissOf<bool>(
            context,
            result: true,
          );
        },
      ),
    ],
  ).present(context);
}
