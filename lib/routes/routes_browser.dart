import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/browser/steam_login_browser_page.dart';

/// 库存相关路由
const browserRoutes = <AutoRoute>[
  // 登录页面（通过Steam登录）
  AutoRoute(
    path: BrowserRouteNames.steamLogin,
    page: SteamLoginBrowserPage,
  ),
];

abstract class BrowserRouteNames {
  static const String steamLogin = "/browsers/login_by_steam";
}
