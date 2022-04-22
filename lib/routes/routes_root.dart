/*
设置有关页面的路由配置
 */
import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/home/home.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

const rootTabRoutes = <AutoRoute>[
  AutoRoute(
    path: RouteName.homeTab,
    page: HomePage,
  ),
  AutoRoute(
    path: RouteName.mallTab,
    page: ShoppingMall,
  ),
  AutoRoute(
    path: RouteName.inventoryTab,
    page: StocksManagerPage,
    guards: [AuthGuard],
    usesPathAsKey: true,
  ),
  AutoRoute(
    path: RouteName.myselfTab,
    page: Myself,
  ),
];
