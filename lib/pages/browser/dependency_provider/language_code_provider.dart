import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:webview_flutter/platform_interface.dart';

/// 通过cookie为网页提供应用当前语言设置信息。
/// 需要确定domain
class LanguageCodeProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> generateDependency(String? initialUrl) async {
    final code = currentLocale.value?.languageCode;
    final List<WebViewCookie> addCookies = [];
    if (code != null) {
      addCookies.add(WebViewCookie(
        name: 'language',
        value: code,
        domain: initialUrl != null
            ? Uri.parse(initialUrl).host
            : Env.envConfig.domain.wildcardDomain,
      ));
    }
    final superDependency = await super.generateDependency(initialUrl);
    return superDependency.copyWith(
        initialCookies: superDependency.initialCookies + addCookies);
  }
}
