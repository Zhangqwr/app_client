import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 供应求购 失败弹窗
presentWantOfferFailDialog(BuildContext context, {String? message}) {
  return AppDialog(
    title: S.current.supplyError,
    contentWidgets: [
      Center(
        child: Text(
          message ?? '',
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.border(
        title: S.current.commonBtnTitleSure,
        onTap: () async {
          AppDialog.dismiss(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.lookOrder,
        onTap: () async {
          AppDialog.dismiss(context, false);
          context.router.push(const SellOrderPageRoute());
        },
      ),
    ],
  ).present(context);
}
