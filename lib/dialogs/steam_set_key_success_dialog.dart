import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 设置steam apikey 和 交易链接成功
Future<bool?> presentSteamSetKeySuccessDialog(BuildContext context,
    {required bool isTradeOffer}) {
  return AppDialog<bool>(
    content: isTradeOffer
        ? S.current.getTradeOfferLinkSuccess
        : S.current.getApiKeySuccess,
    actions: [
      AppDialogAction.confirm(
        onTap: () => AppDialog.dismiss(context, true),
      ),
    ],
  ).present(context);
}
