import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 存在太多订单弹窗
Future<bool?> presentCheckOrderNeedsTradeOfferFailDialog(BuildContext context) {
  return AppDialog<bool?>(
    content: S.current.failedPleaseTryOrNot,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.of(context).pop(false);
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.of(context).pop(true);
        },
      ),
    ],
  ).present(context);
}
