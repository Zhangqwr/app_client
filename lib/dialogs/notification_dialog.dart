import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

/// 通知Dialog。
Future<T?> presentNotificationDialog<T>({
  required BuildContext context,
  String? title,
  String? message,
}) {
  return AppDialog<T>(
    title: title,
    content: message,
    actions: [
      AppDialogAction.confirm(onTap: () => AppDialog.dismiss(context)),
    ],
  ).present(context);
}
