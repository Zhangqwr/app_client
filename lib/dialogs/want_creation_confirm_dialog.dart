import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../models/view_model/user_model.dart';

/// 确认发起求购弹窗
presentWantCreationConfirmDialog(
  BuildContext context, {
  required int count,
  required double price,
  required VoidCallback onConfirm,
}) {
  final user = context.read<UserModel>();
  return AppDialog(
    title: S.current.confirmWant,
    contentWidgets: [
      AppDialogStatisticItem(
          title: S.current.number, detail: '{$count}${S.current.piece}'),
      AppDialogStatisticItem(
          title: S.current.unitPrice,
          detail:
              '{${price.toStringAsFixed(2).insertSymbolAtStart('', user.currency())}}'),
      AppDialogStatisticItem(
          title: S.current.wantTotalPrice,
          detail:
              '{${(count * price).toStringAsFixed(2).insertSymbolAtStart('', user.currency())}}'),
    ],
    actions: [
      AppDialogAction.cancel(
        onTap: () => AppDialog.dismiss(context, DialogPopValueCancel()),
      ),
      AppDialogAction.confirm(
        title: S.current.confirmWant,
        onTap: () {
          AppDialog.dismiss(context, DialogPopValueOk());
          onConfirm();
        },
      ),
    ],
  ).present(context);
}
