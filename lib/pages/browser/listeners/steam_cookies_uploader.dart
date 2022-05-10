import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 上传steam网站cookies
class SteamCookiesUploader extends BrowserNavigationResolverListener {
  static const String targetDomain = "https://steamcommunity.com";

  @override
  didNavigateRequest(
      BrowserNavigationResolver resolver, NavigationRequest request) {}

  @override
  didPreventRequest(
      BrowserNavigationResolver resolver, NavigationRequest request) async {
    final cookies = await WebviewCookieManager().getCookies(targetDomain);
    final ret = cookies.map((e) => '${e.name}=${e.value}').join("; ");
    Log.d('start upload steam cookie: $ret');
    SteamUtils.setSteamCookies(cookies);
    await BaseNetWork.instance.openapi.getMeApi().uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = ret),
        );
    Log.d('upload steam cookie done');
  }
}
