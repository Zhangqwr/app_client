import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

presentSteamRegisterTimeUnavailableDialog(BuildContext context) {
  return AppDialog(
      title: S.current.steamPerfectInformation,
      content: S.current.steamRegisterTimeUnavailable,
      actions: [
        AppDialogAction.confirm(onTap: () {
          AppDialog.dismiss(
            context,
          );
        })
      ]).present(context);
}
