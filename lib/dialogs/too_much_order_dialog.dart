import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 存在太多订单弹窗
Future<bool?> presentTooMuchOrderDialog(BuildContext context) {
  return AppDialog<bool?>(
    title: '购买失败',
    contentWidgets: [
      const Center(
        child: Text(
          '当前存在购买订单过多，请稍后再试。',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}
