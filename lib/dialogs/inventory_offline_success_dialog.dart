import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 下架成功弹窗
Future<bool?> presentInventoryOfflineSuccessDialog(
  BuildContext context, {
  required int success,
  required int expect,
}) {
  return AppDialog<bool>(
    title: S.current.downTheShelves,
    content: (expect != success
        ? S.current
            .successDownTheShelvesResultNumberNotice(success, expect - success)
        : S.current.deSelling + "{$success}" + S.current.piece),
    delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.close,
        onTap: () => Navigator.pop(context),
      )
    ],
  ).present(context);
}
