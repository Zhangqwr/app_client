import 'package:cs2go_app/pages/browser/browser_dependency.dart';
import 'package:cs2go_app/pages/browser/widgets/browser_dependency_provider.dart';
import 'package:package_info/package_info.dart';
import 'package:webview_flutter/platform_interface.dart';

/// 通过cookie为网页提供app版本信息。
/// 需要确定domain
class AppVersionProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> getDependency() async {
    final dep = await super.getDependency();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    final version = WebViewCookie(
        name: 'cs2goVersion', value: packageInfo.version, domain: '.vs-n.cn');
    return dep.copyWith(initialCookies: dep.initialCookies + [version]);
  }
}
