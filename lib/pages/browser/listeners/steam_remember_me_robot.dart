import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// steam 登陆页，自动勾选记住我
class SteamRememberMeRobot extends BrowserListener {
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (url.contains(
        'https://steamcommunity.com/login/home/?from=need_steam_login')) {
      await controller.runJavascript(
          'window.document.getElementById("remember_login").click();');
    }
    super.onWebViewFinishLoad(controller, url, context);
  }
}
