import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/section/discount_rank.dart';
import 'package:cs2go_app/pages/section/suit.dart';
import 'package:cs2go_app/pages/section/trend_rank.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class SectionRouteNames {
  /// 趋势排行
  static const String trendRank = '/section/trend_rank';

  /// 折扣排行
  static const String discountRank = '/section/discount_rank';

  /// 套装推荐
  static const String suit = '/section/suit';
}

/*
专题有关页面的路由配置
 */
const sectionRoutes = <AutoRoute>[
  AutoRoute(path: SectionRouteNames.suit, guards: [AuthGuard], page: SuitPage),
  AutoRoute(
      path: SectionRouteNames.trendRank, guards: [AuthGuard], page: TrendRank),
  AutoRoute(
      path: SectionRouteNames.discountRank,
      guards: [AuthGuard],
      page: DiscountRank),
];
