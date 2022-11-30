/*
设置有关页面的路由配置
 */
import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/want/want_accessory_picker_page.dart';
import 'package:cs2go_app/pages/want/want_creation_page.dart';
import 'package:cs2go_app/pages/want/want_detail.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class WantRoutesName {
  // 发起求购
  static const String orderBy = '/want/launch';

  // 求购详情
  static const String myWantDetail = '/want/detail';

  /// 求购tabs
  static const String myWantTabs = '/my/want/tabs';

  /// 等待求购收货
  static const String myWantReceive = '/my/want/receive';
}

const wantRoutes = <AutoRoute>[
  AutoRoute(
      path: WantRoutesName.orderBy,
      guards: [AuthGuard],
      page: WantCreationPage),
  AutoRoute(
      path: WantRoutesName.myWantDetail, guards: [AuthGuard], page: WantDetail),
  AutoRoute(
      path: WantRoutesName.myWantTabs, guards: [AuthGuard], page: WantTabsPage),
  AutoRoute(
      path: WantRoutesName.myWantReceive,
      guards: [AuthGuard],
      page: WantAccessoryPickerPage),
];
