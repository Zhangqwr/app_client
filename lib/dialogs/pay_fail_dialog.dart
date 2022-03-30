import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 购买失败弹窗
presentBuyFailDialog(BuildContext context,
    {String? title, VoidCallback? onCancel, VoidCallback? onConfirm}) {
  return AppDialog(
    title: title ?? '报价发送失败',
    contentWidgets: [
      const Center(
        child: Text(
          '请前往购买记录查看订单失败原因，支付金额已原路退回。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.cancel(
        title: '关闭',
        onTap: onCancel,
      ),
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
