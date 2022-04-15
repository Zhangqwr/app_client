import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 设置steam apikey 和 交易链接失败
Future<bool?> presentSteamSetKeyFailDialog(BuildContext context) {
  return AppDialog<bool>.failed(
    content:
        '${S.current.tradeLinkApiKeyFail}，${S.current.pleaseOperationManual}',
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
