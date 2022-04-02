import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentSteamUntradableDialog(
  BuildContext context, {
  String? title,
}) {
  return AppDialog<bool>(
    title: title ?? '店铺设置',
    content: 'steam无法交易/未绑定令牌，无法开启店铺',
    actions: [
      AppDialogAction.confirm(
        onTap: () {
          AppDialog.dismissOf<bool>(
            context,
            result: true,
          );
        },
      ),
    ],
  ).present(context);
}
