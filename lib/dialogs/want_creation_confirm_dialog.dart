import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// 确认发起求购弹窗
presentWantCreationConfirmDialog(
  BuildContext context, {
  required int count,
  required double price,
  required VoidCallback onConfirm,
}) {
  return AppDialog(
    title: '确认求购',
    contentWidgets: [
      AppDialogStatisticItem(title: '数量', detail: '{$count}件'),
      AppDialogStatisticItem(
          title: '单价',
          detail: '{${price..toStringAsFixed(2).insertSymbolAtStart()}}'),
      AppDialogStatisticItem(
          title: '求购总价',
          detail:
              '{${(count * price).toStringAsFixed(2).insertSymbolAtStart()}}'),
    ],
    actions: [
      AppDialogAction.cancel(
        onTap: () => Navigator.of(context).pop(DialogPopValueCancel()),
      ),
      AppDialogAction.confirm(
        title: '确认求购',
        onTap: () {
          Navigator.of(context).pop(DialogPopValueOk());
          onConfirm();
        },
      ),
    ],
  ).present(context);
}
