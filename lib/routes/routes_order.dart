import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_pay_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: BuyOrderPage.routeName,
    page: BuyOrderPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingPayPage.routeName,
    page: BuyOrderWaitingPayPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingReceivePage.routeName,
    page: BuyOrderWaitingReceivePage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: BuyOrderWaitingSendTradePage.routeName,
    page: BuyOrderWaitingSendTradePage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: SellOrderPage.routeName,
    page: SellOrderPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: SellOrderWaitingDeliverPage.routeName,
    page: SellOrderWaitingDeliverPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderDetailPage.routeName,
    page: OrderDetailPage,
    guards: [AuthGuard],
  ),
];
