import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 没到可以取消订单的时间
Future<DialogPopValue?> presentCancelOrderDelayedDialog(
  BuildContext context,
) {
  return AppDialog<DialogPopValue>(
    content: S.current
        .cancelOrderTips(ConfigStore.instance.cancelOrderDelayByMinutes),
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.iSee,
        onTap: () {
          AppDialog.dismiss(context, DialogPopValueOk());
        },
      ),
    ],
  ).present(context);
}
