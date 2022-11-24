import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 没到可以取消订单的时间
Future<bool?> presentCancelOrderConfirmDialog(
  BuildContext context,
) {
  return AppDialog<bool>(
    title: S.current.cancelOrder,
    content: S.current.cancelOrderConfirmTips,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.border(
        title: S.current.waitingMore,
        onTap: () {
          AppDialog.dismiss(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
    ],
  ).present(context);
}
