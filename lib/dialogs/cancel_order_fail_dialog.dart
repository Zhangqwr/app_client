import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 没到可以取消订单的时间
Future<bool?> presentCancelOrderFailDialog(
  BuildContext context, String message
) {
  return AppDialog<bool>(
    content: S.current.cancelOrderDidSummitTips,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.iSee,
        onTap: () {
          AppDialog.dismiss(context, true);
        },
      ),
    ],
  ).present(context);
}
