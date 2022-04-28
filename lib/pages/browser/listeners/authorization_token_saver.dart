import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 保存授权cookie
class AuthorizationTokenSaver extends BrowserListener {
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    if (!url.contains(ApiConfig.baseURL)) {
      return;
    }
    final cookieManager = WebviewCookieManager();
    final cookies = await cookieManager.getCookies(ApiConfig.baseURL);
    final token = cookies.where((e) => e.name == 'Authorization').toList();
    MyCookie.cookieJar.saveFromResponse(Uri.parse(ApiConfig.baseURL), token);
    super.onWebViewFinishLoad(controller, url, context);
  }
}
