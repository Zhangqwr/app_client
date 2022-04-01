import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 店铺封禁 弹窗
Future<bool?> presentShopForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  return AppDialog<bool?>(
    title: title ?? '店铺封禁',
    content:
        "店铺已封禁，已上架物品不会进行展示，无法上架新物品 ${allowed != null ? '\n截止：${allowed.formattedByYYYYMMDDHHMMSS}' : ''}",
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
