import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentSkipSteamSettingDialog(
  BuildContext context,
) {
  return AppDialog<bool>(
    title: S.current.skipSteamSetting,
    content: S.current.tradeAfterFillSteamInfoInMyPageContinue,
    actions: [
      AppDialogAction.cancel(
          onTap: () => AppDialog.dismissOf<bool>(context, result: false)),
      AppDialogAction.confirm(
          onTap: () => AppDialog.dismissOf<bool>(context, result: true)),
    ],
  ).present(context);
}
