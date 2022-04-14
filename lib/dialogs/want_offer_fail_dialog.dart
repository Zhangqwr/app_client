import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 供应求购 失败弹窗
presentWantOfferFailDialog(BuildContext context, {String? message}) {
  return AppDialog.failed(
    titleWidget: Center(
      child: Text(
        S.current.supplyError,
        style: const TextStyle(
          color: AppColors.alarmRed,
        ),
      ),
    ),
    contentWidgets: [
      Center(
        child: Text(
          message ?? '',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () async {
          Navigator.pop(context, false);
        },
      ),
    ],
  ).present(context);
}
