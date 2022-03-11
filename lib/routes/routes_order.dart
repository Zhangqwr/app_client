import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';
import 'package:cs2go_app/pages/order/list/order_waiting_receive_page.dart';

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: OrderRoutesName.orderDetail,
    page: OrderDetailPage,
  ),
  AutoRoute(
    path: OrderRoutesName.ordersWantReceiving,
    page: OrderWaitingReceivePage,
  ),
];

abstract class OrderRoutesName {
  /// 订单详情
  static const String orderDetail = "orders/:id";

  /// 求购记录-等待收货
  static const String ordersWantReceiving = "orders/want/receive";
}
