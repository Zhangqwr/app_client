import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/level_details/accessory_category_detail_page.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/market/type_detail_page.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class MarketRouteNames {
  // 物品品类在售详情（单个产品单元）
  static const String levelDetails = '/market/spu/page';

  // 单个物品详情（物品分类下的某个具体物品）
  static const String secondaryDetails = '/market/sku/page';

  // 物品分类详情页面
  static const String typeDetailPage = "/market/type_detail";
}

/*
商城有关页面的路由配置
 */
const marketRoutes = <AutoRoute>[
  AutoRoute(
      path: MarketRouteNames.typeDetailPage,
      guards: [AuthGuard],
      page: TypeDetailPage),
  AutoRoute(
      path: MarketRouteNames.levelDetails, page: AccessoryCategoryDetailPage),
  AutoRoute(
      path: MarketRouteNames.secondaryDetails,
      guards: [AuthGuard],
      page: SecondaryDetails),
];
