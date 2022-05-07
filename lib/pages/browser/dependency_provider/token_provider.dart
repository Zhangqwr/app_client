import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TokenProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> generateDependency(String? initialUrl) async {
    /// 查找当前api对应的授权token
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    final apiCookies = MyCookie.cookieJar.domainCookies[apiDomain.host];
    if (apiCookies == null) {
      return super.generateDependency(initialUrl);
    }
    try {
      final targetPair = apiCookies.values
          .firstWhere((element) => element.keys.contains('Authorization'));
      final cookie = targetPair['Authorization'];
      if (cookie == null) {
        return super.generateDependency(initialUrl);
      }
      final append = WebViewCookie(
        name: cookie.cookie.name,
        value: cookie.cookie.value,
        domain: initialUrl != null
            ? Uri.parse(initialUrl).host
            : ".${Env.envConfig.domain}",
      );

      final superDependency = await super.generateDependency(initialUrl);
      return superDependency.copyWith(
          initialCookies: superDependency.initialCookies + [append]);
    } catch (_) {
      return super.generateDependency(initialUrl);
    }
  }
}
