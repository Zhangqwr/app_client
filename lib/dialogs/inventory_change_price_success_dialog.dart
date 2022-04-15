import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 改成成功弹窗
Future<bool?> presentInventoryChangePriceSuccessDialog(
  BuildContext context, {
  required int success,
  required int expect,
}) {
  return AppDialog<bool>(
    title: S.current.commonBtnTitleChangePrice,
    content: success == expect
        ? S.current.priceModified + "（$success）" + S.current.piece
        : S.current.changePriceResultNumberNotice(success, expect - success),
    delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.close,
        onTap: () => Navigator.pop(context),
      )
    ],
  ).present(context);
}
