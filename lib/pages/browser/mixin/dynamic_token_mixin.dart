import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 根据用户登录状态改变webview的token
mixin DynamicTokenMixin {
  /// 根据用户登录状态改变webview的token。
  /// 用户已登录：加入最新的token。
  /// 用户未登录：移除token。
  syncAuthorizationCookieToWebView(String domain) async {
    final cookie = await MyCookie.authorizationCookie();
    if (cookie != null) {
      Log.d("syncAuthorizationCookieToWebView ${cookie.value}");
      final manager = CookieManager();
      await manager.setCookie(
        WebViewCookie(name: cookie.name, value: cookie.value, domain: domain),
      );
    }
  }
}
