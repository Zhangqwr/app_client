import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// steam cookie过期 弹窗
Future<DialogPopValue?> presentSteamCookieInvalidDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.needVerify,
    content: S.current.needVerifyYourSteamAccount,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context, DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        title: S.current.goLogin,
        onTap: () {
          Navigator.pop(context);
          SteamUtils.gotoSteamLogin(context);
        },
      ),
    ],
  ).present(context);
}
