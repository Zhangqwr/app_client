import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/demo/demo_custom_tab_bar.dart';
import 'package:cs2go_app/pages/demo/demo_intl_page.dart';
import 'package:cs2go_app/pages/demo/demo_netimage.dart';
import 'package:cs2go_app/pages/demo/demo_placeholder_page.dart';
import 'package:cs2go_app/pages/demo/demo_screen_rotate.dart';
import 'package:cs2go_app/pages/demo/demo_search_enter_page.dart';
import 'package:cs2go_app/pages/demo/demo_search_keyword_page.dart';
import 'package:cs2go_app/pages/demo/demo_show_gif_page.dart';
import 'package:cs2go_app/pages/demo/demo_sliver_appbar_page.dart';
import 'package:cs2go_app/pages/demo/demo_tab_app_bar_page.dart';
import 'package:cs2go_app/widgets/async/demo.dart';
import 'package:cs2go_app/widgets/dialog/demo.dart';

abstract class DemoRoutesName {
  // Demo页面
  static const String demoSearchEnter = "/demo/demoSearchEnter";

  // Demo页面
  static const String demoSearchKeyword = "/demo/demoSearchKeyword";

  // Demo页面
  static const String demoCustomTabBar = "/demo/demoCustomTabBar";

  // Demo页面
  static const String demoTabAppBarPage = "/demo/demoTabAppBarPage";

  // Demo页面
  static const String demoNetImagePage = "/demo/demoNetImagePage";

  // Demo页面
  static const String demoScreenRotate = "/demo/demoScreenRotate";

  // Demo页面
  static const String demoSliverAppBarPage = "/demo/demoSliverAppBarPage";

  // Demo页面
  static const String demoShowGifPage = "/demo/demoShowGifPage";

  // Demo页面
  static const String demoIntlPage = "/demo/demoIntlPage";

  // Demo页面
  static const String demoPlaceholderPage = "/demo/demoPlaceholderPage";

  /// 全屏弹窗组件
  static const String demoAppDialog = '/demo/appDialogPage';

  /// 饰品小组件演示
// static const String demoAccessoryWidgets = '/demo/accessoryWidgetsPage';
}

/*
Demo有关页面的路由配置
 */
const demoRoutes = <AutoRoute>[
  AutoRoute(path: DemoRoutesName.demoSearchEnter, page: DemoSearchEnterPage),
  AutoRoute(
      path: DemoRoutesName.demoSearchKeyword, page: DemoSearchKeyWordPage),
  AutoRoute(path: DemoRoutesName.demoCustomTabBar, page: DemoCustomTabBarPage),
  // AutoRoute(path: DemoRoutesName.demoAccessoryWidgets, page: AccessoryWidgetsPage),
  AutoRoute(path: DemoRoutesName.demoAppDialog, page: AppDialogDemoPage),
  AutoRoute(path: DemoRoutesName.demoTabAppBarPage, page: DemoTabAppBarPage),
  AutoRoute(path: DemoRoutesName.demoNetImagePage, page: DemoNetImagePage),
  AutoRoute(path: DemoRoutesName.demoScreenRotate, page: DemoScreenRotate),
  AutoRoute(path: DemoRoutesName.demoShowGifPage, page: DemoShowGifPage),
  AutoRoute(
      path: DemoRoutesName.demoSliverAppBarPage, page: DemoSliverAppBarPage),
  AutoRoute(path: DemoRoutesName.demoIntlPage, page: DemoIntlPage),
  AutoRoute(
      path: DemoRoutesName.demoPlaceholderPage, page: DemoPlaceholderPage),
  AutoRoute(path: AsyncWidgetDemoPage.routeName, page: AsyncWidgetDemoPage),
];
