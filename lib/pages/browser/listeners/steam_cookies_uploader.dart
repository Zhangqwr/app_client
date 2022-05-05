import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/browser/listeners/browser_listener.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 上传steam网站cookies
class SteamCookiesUploader extends BrowserListener {
  static const String targetDomain = "https://steamcommunity.com";

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    Log.d('SteamCookiesUploader in progress');
    if (url.contains(targetDomain)) {
      final cookies = await WebviewCookieManager().getCookies(targetDomain);
      final ret = cookies.map((e) => '${e.name}=${e.value}').join("; ");
      Log.d('start upload steam cookie: $ret');
      await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
            cookiesRequest: CookiesRequest((c) => c..data = ret),
          );
      Log.d('upload steam cookie done');
    }
    super.onWebViewFinishLoad(controller, url, context);
  }
}
