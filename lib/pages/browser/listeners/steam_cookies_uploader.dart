import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 上传steam网站cookies
class SteamCookiesUploader extends BrowserListener
    implements BrowserNavigationResolverListener {
  static const String targetDomain = "https://steamcommunity.com";

  _do() async {
    // steamLoginSecure=76561199049473828%7¢%7C1C343A77D832DCC21D1BD763847DBCBFC8C98115:
    final cookies = await WebviewCookieManager().getCookies(targetDomain);
    final showUpload = cookies
        .where((element) => element.name == "steamLoginSecure")
        .isNotEmpty;
    if (showUpload == false) {
      return;
    }

    /// 保存本地
    MyCookie.cookieJar.saveFromResponse(Uri.parse(targetDomain), cookies);

    /// 上传服务器
    final ret = cookies.map((e) => '${e.name}=${e.value}').join("; ");
    Log.d('start upload steam cookie: $ret');
    SteamUtils.setSteamCookies(cookies);
    await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = ret),
        );
    Log.d('upload steam cookie done');
  }

  @override
  beforeNavigateRequest(
      BrowserNavigationResolver resolver, NavigationRequest request) async {
    await _do();
  }

  @override
  beforePreventRequest(
      BrowserNavigationResolver resolver, NavigationRequest request) async {}

  /// 页面加载完成
  @override
  void onWebViewFinishLoad(
      WebViewController controller, String url, BuildContext context) async {
    await _do();
    super.onWebViewFinishLoad(controller, url, context);
  }
}
