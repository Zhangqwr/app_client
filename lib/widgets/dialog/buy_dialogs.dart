import 'package:flutter/cupertino.dart';

import 'app_dialog.dart';

/// 支付成功后的弹窗
presentPaySuccessDialog(BuildContext context, {VoidCallback? onConfirm}) {
  AppDialog(
    title: '支付成功',
    contentWidgets: [
      const Center(
        child: Text(
          '向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: '发起报价',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}

/// 发送报价成功弹窗
presentSendOfferSuccessDialog(BuildContext context,
    {VoidCallback? onCancel, VoidCallback? onConfirm}) {
  AppDialog(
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
      AppDialogAction.confirm(
        title: '查看订单',
        onTap: onConfirm,
      ),
    ],
  ).present(context);
}
