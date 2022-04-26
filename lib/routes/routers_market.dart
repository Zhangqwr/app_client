import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/level_details/accessory_category_detail_page.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/market/type_detail_page.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
商城有关页面的路由配置
 */
const marketRoutes = <AutoRoute>[
  AutoRoute(
      path: RouteName.typeDetailPage,
      guards: [AuthGuard],
      page: TypeDetailPage),
  AutoRoute(path: RouteName.levelDetails, page: AccessoryCategoryDetailPage),
  AutoRoute(
      path: RouteName.secondaryDetails,
      guards: [AuthGuard],
      page: SecondaryDetails),
];
