/// 状态列表 1：待支付；  2：待发货；  3：待收货；  4：成功；  5：失败；  6：超时;

/// 订单状态。方便在OrderList中作为参数传入。
abstract class OrderStatus {
  /// 转换成数字表示
  int get toInt;
}

/// 待支付
/// 买家：显示 支付 按钮
/// 卖家：无操作
class OrderStatusWaitingPay extends OrderStatus {
  @override
  int get toInt => 1;
}

/// 待发货。需要发起报价的一方发送报价。
/// 商城买卖订单：
/// 买家：显示 发送报价 按钮
/// 卖家：无操作
/// 求购订单：
/// 买家：无操作
/// 卖家：显示 发送报价 按钮
class OrderStatusWaitingSend extends OrderStatus {
  @override
  int get toInt => 2;
}

/// 待收货。需要接收报价的一方接收报价。
/// 商城买卖订单：
/// 买家：无操作
/// 卖家：显示 接收报价 按钮
/// 求购订单：
/// 买家：显示 接收报价 按钮
/// 卖家：无操作
class OrderStatusWaitingReceive extends OrderStatus {
  @override
  int get toInt => 3;
}

/// 已成功。订单正常结束
class OrderStatusSuccess extends OrderStatus {
  @override
  int get toInt => 4;
}

/// 已失败
class OrderStatusFailed extends OrderStatus {
  @override
  int get toInt => 5;
  final Object? reason;
  OrderStatusFailed({this.reason});
}
