import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:webview_flutter/platform_interface.dart';

/// steam登录页的cookie保存. 便于下次登陆时，steam识别当前浏览器
class SteamLoginCookiesProvider extends BrowserDependencyProvider {
  static const String targetDomain = "https://steamcommunity.com";
  @override
  Future<BrowserDependency> generateDependency(String? initialUrl) async {
    if (initialUrl == null) {
      return super.generateDependency(initialUrl);
    }
    final cookies =
        await MyCookie.cookieJar.loadForRequest(Uri.parse(targetDomain));
    if (cookies.isEmpty) {
      return super.generateDependency(initialUrl);
    }
    final append = cookies
        .map((e) => WebViewCookie(
              name: e.name,
              value: e.value,
              domain: e.domain ?? targetDomain,
            ))
        .toList(growable: false);

    final superDependency = await super.generateDependency(initialUrl);
    return superDependency.copyWith(
        initialCookies: superDependency.initialCookies + append);
  }
}
