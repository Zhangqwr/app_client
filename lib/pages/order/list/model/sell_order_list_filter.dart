import 'package:cs2go_app/pages/order/order_status_enum.dart';

import 'order_list_filter.dart';

/// null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
class SellOrderFilterAll implements OrderListFilter {
  @override
  String get name => "全部";

  @override
  int? get toServerStatus => null;
}

/// 售卖订单 - 等待发货
class SellOrderFilterWaitingDeliver implements OrderListFilter {
  @override
  String get name => "等待发货";

  @override
  int? get toServerStatus => OrderStatusEnum.waitSend.statusCode;
}
