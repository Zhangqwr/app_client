import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 可提现余额不足弹窗
Future<DialogPopValue?> presentCashBalanceDeficientDialog(
    BuildContext context) {
  return AppDialog<DialogPopValue?>(
    title: S.current.balanceNotEnough,
    contentWidgets: [],
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.of(context).pop(DialogPopValueCancel());
        },
      ),
    ],
  ).present(context);
}
