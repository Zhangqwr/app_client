abstract class OrderUtils {
  /// 获取订单状态描述（1：待支付；2：待发货；3：待收货；4：已完成；5：发货失败；6：超时；）
  static String getOrderStatusDescription(int? status) {
    if (status == null) {
      return '未知状态';
    }
    switch (status) {
      case 1:
        return '待支付';
      case 2:
        return '待发货';
      case 3:
        return '待收货';
      case 4:
        return '已完成';
      case 5:
        return '发货失败';
      case 6:
        return '已超时';
      default:
        return '未知状态';
    }
  }

  /// 获取订单状态描述（1：待支付；2：待发货；3：待收货；4：已完成；5：发货失败；6：超时；）
  static String getOrderSuggestOperation(int? status) {
    if (status == null) {
      return '未知状态';
    }
    switch (status) {
      case 1:
        return '待支付';
      case 2:
        return '待发货';
      case 3:
        return '待收货';
      case 4:
        return '已完成';
      case 5:
        return '发货失败';
      case 6:
        return '已超时';
      default:
        return '未知状态';
    }
  }

  /// 判断是否需要支付
  static bool getOrderNeedsPay(int? status) {
    return status == 1;
  }

  /// 判断是否需要支付
  static bool getOrderNeedsDeliver(int? status) {
    return status == 2;
  }

  /// 判断是否需要支付
  static bool getOrderNeedsReceive(int? status) {
    return status == 3;
  }

  /// 判断是否需要操作
  static bool getOrderNeedsOperate(int? status) {
    return getOrderNeedsPay(status) ||
        getOrderNeedsDeliver(status) ||
        getOrderNeedsReceive(status);
  }

  /// 判断订单是否失败
  static bool getOrderIsFailedByStatus(int? status) {
    return status == 5 || status == 6;
  }

  /// 支付方式（0：余额；1：支付宝；2：微信支付；3：其他；）
  static String getPayDescription(int? type) {
    if (type == null) {
      return '未知方式';
    }
    switch (type) {
      case 0:
        return '余额支付';
      case 1:
        return '支付宝支付';
      case 2:
        return '微信支付';
      default:
        return '未知方式';
    }
  }
}
