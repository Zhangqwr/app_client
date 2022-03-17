import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_pay_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_send_trade_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_page.dart';
import 'package:cs2go_app/pages/order/list/sell_order_waiting_deliver_page.dart';

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: BuyOrderPage.routeName,
    page: BuyOrderPage,
  ),
  AutoRoute(
    path: BuyOrderWaitingPayPage.routeName,
    page: BuyOrderWaitingPayPage,
  ),
  AutoRoute(
    path: BuyOrderWaitingReceivePage.routeName,
    page: BuyOrderWaitingReceivePage,
  ),
  AutoRoute(
    path: BuyOrderWaitingSendTradePage.routeName,
    page: BuyOrderWaitingSendTradePage,
  ),
  AutoRoute(
    path: SellOrderPage.routeName,
    page: SellOrderPage,
  ),
  AutoRoute(
    path: SellOrderWaitingDeliverPage.routeName,
    page: SellOrderWaitingDeliverPage,
  ),
  AutoRoute(
    path: OrderDetailPage.routeName,
    page: OrderDetailPage,
  ),
];
