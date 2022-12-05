import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

Future<DialogPopValue?> presentSteamUnTradAbleDialog(
  BuildContext context, {
  String? title,
}) {
  return AppDialog<DialogPopValue>(
    title: title ?? S.current.steamUnableToTrade,
    content: S.current.yourSteamUnableToTradePleaseTryAgainLater,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismiss<DialogPopValue>(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}
