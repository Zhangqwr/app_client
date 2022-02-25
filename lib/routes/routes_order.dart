import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/order/detail/order_detail_page.dart';

/// 订单相关路由
const orderRoutes = <AutoRoute>[
  AutoRoute(
    path: OrderRoutesName.orderDetail,
    page: OrderDetailPage,
  ),
];

abstract class OrderRoutesName {
  /// 订单详情
  static const String orderDetail = "orders/:id";
}
