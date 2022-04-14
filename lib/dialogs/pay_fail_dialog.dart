import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 购买失败弹窗
presentBuyFailDialog(BuildContext context,
    {String? title, VoidCallback? onConfirm}) {
  return AppDialog.failed(
    title: title ?? S.current.buyError,
    contentWidgets: [
      Center(
        child: Text(
          S.current.buyError + "," + S.current.pleaseRetry,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
