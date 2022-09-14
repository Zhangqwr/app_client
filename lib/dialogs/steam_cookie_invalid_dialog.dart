import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

/// 点击了确认退出
class DialogPopValueGoApp implements DialogPopValue {}

/// steam cookie过期 弹窗
Future<DialogPopValue?> presentSteamCookieInvalidDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.needVerify,
    content: kIsWeb
        ? S.current.goAppVerifySteamCookie
        : S.current.needVerifyYourSteamAccount,
    // delayed: AppDialog.defaultDelay,
    actions: [
      if (kIsWeb)
        AppDialogAction.confirm(
          title: S.current.goApp,
          onTap: () {
            Navigator.pop(context, DialogPopValueGoApp());
            NavigatorUtils.goApp();
          },
        )
      else ...[
        AppDialogAction.cancel(
          onTap: () {
            Navigator.pop(context, DialogPopValueCancel());
          },
        ),
        AppDialogAction.confirm(
          title: S.current.goLogin,
          onTap: () {
            Navigator.pop(context, DialogPopValueOk());
            // context.router.pushNamed(RouteName.steamUpdateCookie);
          },
        )
      ]
    ],
  ).present(context);
}
