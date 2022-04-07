import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 发送报价成功弹窗
presentSendOfferSuccessDialog(BuildContext context,
    {bool enableConfirm = true,
    VoidCallback? onCancel,
    VoidCallback? onConfirm}) {
  return AppDialog(
    title: '报价发送成功',
    contentWidgets: [
      const Center(
        child: Text(
          '请等待卖家回应报价，后续无需再确认。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        title: '关闭',
        onTap: onCancel,
      ),
      if (enableConfirm)
        AppDialogAction.confirm(
          title: '查看订单',
          onTap: onConfirm,
        ),
    ],
  ).present(context);
}
