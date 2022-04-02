import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

/// 确认价格预览弹窗
Future<bool?> presentInventoryOfflineConfirmDialog(
  BuildContext context, {
  String? title,
  required int count,
  required BehaviorSubject<bool> cancelEnabled,
  required BehaviorSubject<Widget> confirmContent,
  required VoidCallback onConfirm,
}) {
  return AppDialog<bool>(
    barrierDismissible: false,
    title: S.current.downTheShelvesConfirm,
    content: S.current.confirmDownTheShelvesSelectedGoods(count),
    actions: [
      AppDialogAction.cancel(
        enabled: cancelEnabled,
        onTap: () {
          Navigator.pop(context, false);
        },
      ),
      AppDialogAction.confirm(
        dynamicContent: confirmContent,
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
