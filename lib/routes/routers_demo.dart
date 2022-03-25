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
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/widgets/async/demo.dart';
import 'package:cs2go_app/widgets/dialog/demo.dart';

/*
Demo有关页面的路由配置
 */
const demoRoutes = <AutoRoute>[
  AutoRoute(path: RouteName.demoSearchEnter, page: DemoSearchEnterPage),
  AutoRoute(path: RouteName.demoSearchKeyword, page: DemoSearchKeyWordPage),
  AutoRoute(path: RouteName.demoCustomTabBar, page: DemoCustomTabBarPage),
  // AutoRoute(path: RouteName.demoAccessoryWidgets, page: AccessoryWidgetsPage),
  AutoRoute(path: RouteName.demoAppDialog, page: AppDialogDemoPage),
  AutoRoute(path: RouteName.demoTabAppBarPage, page: DemoTabAppBarPage),
  AutoRoute(path: RouteName.demoNetImagePage, page: DemoNetImagePage),
  AutoRoute(path: RouteName.demoScreenRotate, page: DemoScreenRotate),
  AutoRoute(path: RouteName.demoShowGifPage, page: DemoShowGifPage),
  AutoRoute(path: RouteName.demoSliverAppBarPage, page: DemoSliverAppBarPage),
  AutoRoute(path: RouteName.demoIntlPage, page: DemoIntlPage),
  AutoRoute(path: RouteName.demoPlaceholderPage, page: DemoPlaceholderPage),
  AutoRoute(path: AsyncWidgetDemoPage.routeName, page: AsyncWidgetDemoPage),
];
