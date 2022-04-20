import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/stocks/confirm_price.dart';
import 'package:cs2go_app/pages/stocks/modify_price.dart';
import 'package:cs2go_app/pages/stocks/selling_stocks.dart';
import 'package:cs2go_app/pages/stocks/steam_to_sell.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';

/// 库存相关路由
const stocksRoutes = <AutoRoute>[
  AutoRoute(
    path: StocksRoutesName.stocksSteam,
    page: SteamToSellPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: StocksRoutesName.stocksConfirmPrice,
    page: ConfirmPricePage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: StocksRoutesName.stocksSelling,
    page: SellingStockPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: StocksRoutesName.stocksManager,
    page: StocksManagerPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: StocksRoutesName.stocksModifyPrice,
    page: ModifyPricePage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
];

abstract class StocksRoutesName {
  /// steam库存列表
  static const String stocksSteam = "stocks/steam";

  /// steam库存上架确认价格
  static const String stocksConfirmPrice = "stocks/steam/sell/confirm";

  /// 正在售卖
  static const String stocksSelling = "stocks/selling";

  /// 正在售卖
  static const String stocksModifyPrice = "stocks/steam/sell/modify";

  /// 库存管理界面
  static const String stocksManager = "stocks/manager";
}
