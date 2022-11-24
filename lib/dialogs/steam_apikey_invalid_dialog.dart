import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/dialog/dialog_pop_value.dart';
import 'package:flutter/cupertino.dart';

/// steam api key 失效弹窗
Future<DialogPopValue?> presentSteamApiKeyInvalidDialog(BuildContext context,
    {String? title}) {
  return AppDialog<DialogPopValue?>(
    title: title ?? S.current.steamPerfectInformation,
    content: S.current.pleaseFillSteamBeforeOperation,
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context, DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        onTap: () {
          Navigator.pop(
              context,
              DialogPopValueNavigate(
                  routeName: SettingRouteNames.steamSetting));
          context.router.pushNamed(SettingRouteNames.steamSetting);
        },
      ),
    ],
  ).present(context);
}
