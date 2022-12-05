/*
设置有关页面的路由配置
 */
import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/home/home.dart';
import 'package:cs2go_app/pages/market/shopping_mall.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class RootTabRoutesName {
  /// 4个tab中的主页
  static const String homeTab = "root-tabs-home";

  /// 4个tab中的商城
  static const String mallTab = "root-tabs-mall";

  /// 4个tab中的库存
  static const String inventoryTab = "root-tabs-inventory";

  /// 4个tab中的我的
  static const String myselfTab = "root-tabs-myself";
}

const rootTabRoutes = <AutoRoute>[
  AutoRoute(
    path: RootTabRoutesName.homeTab,
    page: HomePage,
  ),
  AutoRoute(
    path: RootTabRoutesName.mallTab,
    page: ShoppingMall,
  ),
  AutoRoute(
    path: RootTabRoutesName.inventoryTab,
    page: StocksManagerPage,
    guards: [AuthGuard],
    usesPathAsKey: true,
  ),
  AutoRoute(
    path: RootTabRoutesName.myselfTab,
    page: Myself,
  ),
];
