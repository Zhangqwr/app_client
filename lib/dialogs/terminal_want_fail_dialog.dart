import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// 终止求购失败弹窗
Future<bool?> presentTerminalWantFailDialog(BuildContext context) {
  return AppDialog<bool?>.failed(
    title: S.current.terminationWant,
    contentWidgets: [
      Center(
        child: Text(
          S.current.hadWantingNoNewWanting,
          textAlign: TextAlign.center,
        ),
      )
    ],
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          Navigator.pop(context, true);
        },
      ),
    ],
  ).present(context);
}
