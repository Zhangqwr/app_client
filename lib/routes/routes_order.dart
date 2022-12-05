import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_pay_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';

abstract class OrderRoutesName {
  /// 所有购买订单列表
  static const String buyOrder = "/orders/buy";

  /// 购买订单-等待付款
  static const String buyOrderWaitingPay = "/orders/buy/waiting_pay";

  /// 购买订单-等待收货
  static const String buyOrderWaitingReceive = "/orders/buy/waiting_receive";

  /// 购买订单-等待报价
  static const String buyOrderWaitingSendTrade =
      "/orders/buy/waiting_send_trade";

  /// 出售订单
  static const String sellOrder = "/orders/sell";

  /// 出售订单-等待发货
  static const String sellOrderWaitingDeliver = "/orders/sell/waiting_deliver";

  /// 订单详情页面
  static const String orderDetail = "/orders/:id";
}

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: OrderRoutesName.buyOrder,
    page: BuyOrderPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.buyOrderWaitingPay,
    page: BuyOrderWaitingPayPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.buyOrderWaitingReceive,
    page: BuyOrderWaitingReceivePage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.buyOrderWaitingSendTrade,
    page: BuyOrderWaitingSendTradePage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.sellOrder,
    page: SellOrderPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.sellOrderWaitingDeliver,
    page: SellOrderWaitingDeliverPage,
    guards: [AuthGuard],
  ),
  AutoRoute(
    path: OrderRoutesName.orderDetail,
    page: OrderDetailPage,
    guards: [AuthGuard],
  ),
];
