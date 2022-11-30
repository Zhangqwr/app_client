import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/browser/browser_page.dart';
import 'package:cs2go_app/pages/browser/browser_test_page.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_true_money_webview_page.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/browser/invisible_steam_webview_page.dart';
import 'package:cs2go_app/pages/browser/steam_login_browser_page.dart';
import 'package:cs2go_app/pages/browser/steam_webview_page.dart';

/// 库存相关路由
const browserRoutes = <AutoRoute>[
  // 登录页面（通过Steam登录）
  AutoRoute(
    path: BrowserRouteNames.steamLogin,
    page: SteamLoginBrowserPage,
  ),

  AutoRoute(
    path: BrowserRouteNames.browser,
    page: BrowserPage,
  ),
  AutoRoute(
    path: BrowserRouteNames.browserTester,
    page: BrowserTestPage,
  ),
  AutoRoute(path: BrowserRouteNames.steamWebViewPage, page: SteamWebViewPage),
  AutoRoute(
      path: BrowserRouteNames.invisibleSteamWebViewPage,
      page: InvisibleSteamWebViewPage),
  AutoRoute(
      path: BrowserRouteNames.invisiblePaySolutionWebViewPage,
      page: InvisiblePaySolutionWebViewPage),
  AutoRoute(
      path: BrowserRouteNames.invisiblePaySolutionTrueMoneyWebViewPage,
      page: InvisiblePaySolutionTrueMoneyWebViewPage),
];

abstract class BrowserRouteNames {
  /// 浏览器页面。url参数需要编码
  static const String browser = '/browser';
  static const String steamLogin = "/browsers/login_by_steam";

  /// 测试浏览器页面。url参数需要编码
  static const String browserTester = '/browser/test';
  static const String steamWebViewPage = '/steamWebView';
  static const String invisibleSteamWebViewPage = '/invisibleSteamWebView';
  static const String invisiblePaySolutionWebViewPage =
      '/invisiblePaySolutionWebView';
  static const String invisiblePaySolutionTrueMoneyWebViewPage =
      '/invisiblePaySolutionTrueMoneyWebView';
}
