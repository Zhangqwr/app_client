import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 发送报价成功弹窗
Future<bool?> presentSendOfferSuccessDialog(BuildContext context,
    {bool enableConfirm = true,
    VoidCallback? onCancel,
    VoidCallback? onConfirm}) {
  return AppDialog<bool>(
    title: S.current.sendOfferSuc,
    contentWidgets: [
      Center(
        child: Text(
          S.current.sendOfferSucNotice,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        title: S.current.close,
        onTap: onCancel,
      ),
      if (enableConfirm)
        AppDialogAction.confirm(
          title: S.current.lookOrder,
          onTap: onConfirm,
        ),
    ],
  ).present(context);
}
