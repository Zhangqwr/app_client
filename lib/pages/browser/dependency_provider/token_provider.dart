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
    var apiCookies = await MyCookie.cookieJar.loadForRequest(apiDomain);

    if (apiCookies.isEmpty) {
      return super.generateDependency(initialUrl);
    }
    try {
      final cookie =
          apiCookies.firstWhere((element) => element.name == 'Authorization');
      final append = WebViewCookie(
        name: cookie.name,
        value: cookie.value,
        path: cookie.path ?? '/',

        /// 更改原有domain为现在url对应的domain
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
