import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 购买失败弹窗
presentBuyFailDialog(BuildContext context,
    {String? title, String? message, VoidCallback? onConfirm}) {
  return AppDialog(
    title: title ?? S.current.buyError,
    content: message ?? S.current.buyError + "," + S.current.pleaseRetry,
    actions: [
      AppDialogAction.confirm(
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
