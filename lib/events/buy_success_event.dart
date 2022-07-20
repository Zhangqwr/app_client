/// 购买成功事件
class BuySuccessEvent {
  /// 标识是否为DQF物品
  final bool isDQF;

  /// 用户售卖的物品标识符
  final String? appAsset;

  /// DQF物品标识
  final String? marketHashName;

  // 活动代码（可以适用于所有活动）
  final String? activityCode;

  /// 订单id
  final String orderId;

  BuySuccessEvent({
    required this.isDQF,
    required this.orderId,
    this.appAsset,
    this.marketHashName,
    this.activityCode,
  });
}
