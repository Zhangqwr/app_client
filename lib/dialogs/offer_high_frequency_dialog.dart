import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 报价频繁弹窗
Future<bool?> presentOfferHighFrequencyDialog(BuildContext context,
    {String? title}) {
  return AppDialog<bool?>(
    title: title ?? '购买失败',
    contentWidgets: [
      const Center(
        child: Text(
          '发送报价过于频繁或待处理报价过多，请稍后再试。',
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
