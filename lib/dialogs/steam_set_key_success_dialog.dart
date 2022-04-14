import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 设置steam apikey 和 交易链接成功
Future<bool?> presentSteamSetKeySuccessDialog(BuildContext context) {
  return AppDialog<bool>.successful(
    content: S.current.tradeLinkApiKeySuccess,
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
