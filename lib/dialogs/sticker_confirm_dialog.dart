import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/user-preferences-key.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:sp_util/sp_util.dart';

Future<bool?> presentStickerConfirmDialog(BuildContext context) {
  return AppDialog<bool>(
    title: S.current.toTheShelvesConfirm,
    content: S.current.stickerConfirmTips,
    actions: [
      AppDialogAction.cancel(
        title: S.current.reconfirm,
        onTap: () {
          AppDialog.dismiss(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.continueOnSell,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
    ],
    footer: Container(
      height: 30,
      alignment: Alignment.center,
      padding: EdgeInsets.only(top: 15),
      child: InkWell(
        onTap: () {
          SpUtil.putBool(UserPreferencesKey.skipConfirmSticker, true);
          AppDialog.dismiss(context, true);
        },
        child: Text(
          S.current.noNext,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.color999,
          ),
        ),
      ),
    ),
  ).present(context);
}
