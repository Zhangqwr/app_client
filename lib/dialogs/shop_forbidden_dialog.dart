import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 店铺封禁 弹窗
Future<bool?> presentShopForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<bool?>(
    title: title ?? '店铺封禁',
    content: allowed != null
        ? '您的店铺因违规被封禁！解封日期：{${allowed.toLocal().toString()}。'
        : '您的店铺因违规被封禁！',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}
