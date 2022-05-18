import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';
import 'package:package_info/package_info.dart';
import 'package:webview_flutter/platform_interface.dart';

/// 通过cookie为网页提供app版本信息。
/// 需要确定domain
class AppVersionProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> generateDependency(String? initialUrl) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final version = WebViewCookie(
      name: 'cs2goVersion',
      value: packageInfo.version,
      domain: initialUrl != null
          ? Uri.parse(initialUrl).host
          : Env.envConfig.domain.wildcardDomain,
    );
    final superDependency = await super.generateDependency(initialUrl);
    return superDependency.copyWith(
        initialCookies: superDependency.initialCookies + [version]);
  }
}
