import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TokenProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> getDependency() async {
    /// 查找当前api对应的授权token
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    final apiCookies = MyCookie.cookieJar.domainCookies[apiDomain.host];
    if (apiCookies == null) {
      return super.getDependency();
    }
    try {
      final targetPair = apiCookies.values
          .firstWhere((element) => element.keys.contains('Authorization'));
      final cookie = targetPair['Authorization'];
      if (cookie == null) {
        return super.getDependency();
      }
      final append = WebViewCookie(
        name: cookie.cookie.name,
        value: cookie.cookie.value,
        //为了cookie在任何子域名下访问
        domain: ".${Env.envConfig.domain}",
      );

      final superDependency = await super.getDependency();
      return superDependency.copyWith(
          initialCookies: superDependency.initialCookies + [append]);
    } catch (_) {
      return super.getDependency();
    }
  }
}
