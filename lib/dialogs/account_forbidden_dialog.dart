import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 用户封禁 弹窗
Future<bool?> presentAccountForbiddenDialog(BuildContext context,
    {String? title, DateTime? allowed}) {
  final content =
      "检测到您绑定的Steam账号${defaultUserModel.user != null ? '【${defaultUserModel.user!.steamName}】' : ''}暂不能交易，无法使用购买、上架、求购、供应功能";
  return AppDialog<bool?>(
    title: title ?? '账号封禁',
    content: allowed != null
        ? content + '。\n\n解封日期：{${allowed.formattedByYYYYMMDDHHMMSS}}'
        : content,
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
