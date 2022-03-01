/// 状态列表 1：待支付；  2：待发货；  3：待收货；  4：已完成；  5：发货失败；  6：超时;

/// 状态列表             买家状态/操作                    卖家状态/操作
/// 1：待支付；            待支付/立即支付                 等待支付/无操作
/// 2：待发货；       等待发起报价/立即发起报价       等待买家发起报价/无操作
/// 3：待收货；    等待卖家接收报价/无操作               等待接收报价/接收报价
/// 4：已完成；            已完成/无操作                    已完成/无操作
/// x：订单失败        购买失败/无操作                     卖出失败/无操作
/// 5：发货失败；      发起报价失败/ xxx            等待买家发起报价/无操作
/// 6：超时；              已超时/无操作                   已超时/无操作

abstract class OrderStatus {
  /// 转换成数字表示
  int get toInt;
}

/// 待支付
class OrderStatusPaying extends OrderStatus {
  @override
  int get toInt => 1;
}

/// 待发货
class OrderStatusDelivering extends OrderStatus {
  @override
  int get toInt => 2;
}

/// 待收货
class OrderStatusShipping extends OrderStatus {
  @override
  int get toInt => 3;
}

/// 已完成
class OrderStatusFinished extends OrderStatus {
  @override
  int get toInt => 4;
}
