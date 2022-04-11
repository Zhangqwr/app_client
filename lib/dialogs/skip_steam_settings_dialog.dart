import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentSkipSteamSettingDialog(
  BuildContext context,
) {
  return AppDialog<bool>(
    title: '跳过Steam设置',
    content: '完善Steam信息为交易的前提可在「我的」页面下方继续设置',
    actions: [
      AppDialogAction.cancel(
          onTap: () => AppDialog.dismissOf<bool>(context, result: false)),
      AppDialogAction.confirm(
          onTap: () => AppDialog.dismissOf<bool>(context, result: true)),
    ],
  ).present(context);
}
