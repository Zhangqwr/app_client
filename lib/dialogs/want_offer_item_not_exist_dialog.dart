import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 供应失败弹窗，求购订单不存在
Future<bool?> presentWantOfferItemNotExistDialog(BuildContext context,
    {String? message}) {
  return AppDialog<bool>(
    title: S.current.supplyError,
    content: S.current.wantExpirePleaseReload,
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
