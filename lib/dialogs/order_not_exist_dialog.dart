import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 订单不存在
Future<bool?> presentOrderNotExistDialog(BuildContext context,
    {String? message}) {
  return AppDialog<bool>(
    title: S.current.fail,
    content: S.current.orderNotExist,
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () async {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}
