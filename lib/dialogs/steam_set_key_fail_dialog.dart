import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 设置steam apikey 和 交易链接失败
Future<bool?> presentSteamSetKeyFailDialog(BuildContext context) {
  return AppDialog<bool>(
    content: '获取交易链接 / API KEy 失败，请手动操作',
    actions: [
      AppDialogAction.confirm(
        onTap: () => AppDialog.dismissOf(
          context,
          result: true,
        ),
      ),
    ],
  ).present(context);
}
