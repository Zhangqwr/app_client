import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:flutter/cupertino.dart';

/// steam cookie过期 弹窗
Future<bool?> presentSteamGuardInvalidDialog(BuildContext context,
    {String? title}) {
  return AppDialog<bool?>(
    title: title ?? S.current.notification,
    content: S.current.yourSteamHasNoGuard,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.confirm(
        title: S.current.commonBtnTitleSure,
        onTap: () {
          Navigator.pop(context, true);
          // context.router.pushNamed(RouteName.steamUpdateCookie);
        },
      ),
    ],
  ).present(context);
}
