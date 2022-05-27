import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/browser/browser_widget.dart';

/// 提供steam过期cookie。可以让浏览器显示出记住我的选项
class SteamFakeCookieProvider extends BrowserDependencyProvider {
  @override
  Future<BrowserDependency> generateDependency(String? initialUrl) async {
    final superDependency = await super.generateDependency(initialUrl);
    superDependency.copyWith(
        initialCookies:
            superDependency.initialCookies + SteamUtils.getFakedSteamCookies());
    return superDependency;
  }
}
