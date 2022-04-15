import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

presentInventoryOnlineFailDialog(BuildContext context) {
  return AppDialog(
    content: S.current.onSellFail + "," + S.current.pleaseRetry,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismissOf(context);
        },
      )
    ],
  ).present(context);
}
