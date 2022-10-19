import 'package:cs2go_app/constants/webview_constants.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// steam 登陆页，自动勾选记住我
class SteamRememberMeRobot extends BrowserListener {
  @override
  void onWebViewFinishLoad(WebViewController controller, String url,
      State<BrowserWidget> state) async {
    if (url.contains('https://steamcommunity.com/login/home/')) {
      try {
        await controller.runJavascript(WebViewConstants.clickRememberMeJs);
      } catch (_) {
        Log.d('$_');
      }
    }
    super.onWebViewFinishLoad(controller, url, state);
  }
}
