import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_pay_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: BuyOrderPage.routeName,
    page: BuyOrderPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingPayPage.routeName,
    page: BuyOrderWaitingPayPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingReceivePage.routeName,
    page: BuyOrderWaitingReceivePage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingSendTradePage.routeName,
    page: BuyOrderWaitingSendTradePage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: SellOrderPage.routeName,
    page: SellOrderPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: SellOrderWaitingDeliverPage.routeName,
    page: SellOrderWaitingDeliverPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
  AutoRoute(
    path: OrderDetailPage.routeName,
    page: OrderDetailPage,
    guards: [AuthGuard, EventTrackerAutoGuard],
  ),
];
