import 'package:cs2go_app/constants/steam_link.dart';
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
    title: title ?? '需要验证',
    content: '需要验证您绑定的Steam账号，请登录完成验证',
    // delayed: AppDialog.defaultDelay,
    actions: [
      AppDialogAction.cancel(
        onTap: () {
          Navigator.pop(context, DialogPopValueCancel());
        },
      ),
      AppDialogAction.confirm(
        title: '前往登陆',
        onTap: () {
          Navigator.pop(context,
              DialogPopValueNavigate(routeName: RouteName.webViewPage));
          String title = Uri.encodeComponent("cs2go");
          NavigatorUtils.push(
            context,
            WebViewPageRoute(
                title: title,
                url: SteamLink.steamWebLogin,
                token: null,
                initialCookies: SteamUtils.getSteamCookies()),
          );
        },
      ),
    ],
  ).present(context);
}
