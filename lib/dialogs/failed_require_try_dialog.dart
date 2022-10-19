import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 操作失败，询问是否再次尝试
Future<bool?> presentFailedRequireTryDialog(
    BuildContext context, String? message) {
  return AppDialog<bool?>(
    content: message == null
        ? S.current.failedPleaseTryOrNot
        : "${S.current.failedPleaseTryOrNot}（$message）",
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.of(context).pop(false);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}
