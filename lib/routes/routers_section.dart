import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/level_details/accessory_category_detail_page.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/section/discount_rank.dart';
import 'package:cs2go_app/pages/section/suit.dart';
import 'package:cs2go_app/pages/section/trend_rank.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
专题有关页面的路由配置
 */
const sectionRoutes = <AutoRoute>[
  AutoRoute(
      path: RouteName.suit,
      guards: [AuthGuard],
      page: SuitPage),
  AutoRoute(
      path: RouteName.trendRank,
      guards: [AuthGuard],
      page: TrendRank),
  AutoRoute(
      path: RouteName.discountRank,
      guards: [AuthGuard],
      page: DiscountRank),
];
