import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

class RevealOrdersPopValue extends DialogPopValue {}

Future<DialogPopValue?> presentSteamUnTradAbleDialog(
  BuildContext context, {
  String? title,
}) {
  return AppDialog<DialogPopValue>(
    title: title ?? S.current.buyError,
    content: S.current.pleaseFindReasonInOrderList,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          AppDialog.dismiss<DialogPopValue>(context, DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookOrder,
        onTap: () {
          AppDialog.dismiss<DialogPopValue>(context, RevealOrdersPopValue());
        },
      ),
    ],
  ).present(context);
}
