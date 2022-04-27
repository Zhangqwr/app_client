import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

Future<bool?> presentTerminalWantDialog(
  BuildContext context, {
  required int total,
  required int finished,
  required double money,
}) {
  return AppDialog<bool?>(
    title: S.of(context).terminationWant,
    content: S.current.endWantingToolTips('{$total}', '{$finished}') +
        '\n' +
        S.current.estimatedUnfreezingBalance +
        '{${money.toStringAsFixed(2).insertSymbolAtStart()}}',
    actions: [
      AppDialogAction.cancel(
        title: S.of(context).commonBtnTitleBack,
        onTap: () {
          Navigator.pop(context, false);
        },
      ),
      AppDialogAction.confirm(
        title: S.of(context).confirmTermination,
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}
