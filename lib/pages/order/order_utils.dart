import 'package:cs2go_app/utils/flutter_log.dart';

// 订单状态（轻易不要修改，修改时，需要全面考虑买家和卖家相关订单状态）
enum OrderStatusEnum {
  none, // 没有找到对应值（作为筛选项时，表示全部）
  waitPay, // 待支付
  waitConfirmSendOffer, // 待确认发起报价（买家）
  waitSend, // 待发货（卖家）
  waitReceive, // 待收货（卖家状态）、交易暂挂（买家状态）
  tradeSuccess, // 购买成功
  tradeError, // 购买失败
}

extension OrderStatusExtension on OrderStatusEnum {
  // 订单状态码，需要跟OrderStatusEnum一一对应
  static const statusCodes = {
    OrderStatusEnum.none: 0,
    OrderStatusEnum.waitPay: 1,
    OrderStatusEnum.waitSend: 2,
    OrderStatusEnum.waitReceive: 3,
    OrderStatusEnum.tradeSuccess: 4,
    OrderStatusEnum.tradeError: 5,
    OrderStatusEnum.waitConfirmSendOffer: 7,
  };

  // 获取订单状态对应的code
  int get statusCode {
    final status = statusCodes[this];

    if (status == null) {
      Flog('订单状态值对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 获取对应类型的请求参数
  static OrderStatusEnum getEnumByCode(int? code) {
    OrderStatusEnum enumValue = OrderStatusEnum.none;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
        break;
      }
    }
    if (enumValue == OrderStatusEnum.none) {
      Flog('订单状态值对应有误');
    }
    return enumValue;
  }

  /*
  根据订单状态获取tips
  status 订单状态
  seller 是否是卖家（如果不是买家就是卖家，个别情况展示有区别）
   */
  static String getStatusTips(OrderStatusEnum status, bool seller) {
    String tips = '';
    switch (status) {
      case OrderStatusEnum.none:
        tips = '';
        break;
      case OrderStatusEnum.waitPay:
        tips = '等待支付';
        break;
      case OrderStatusEnum.waitConfirmSendOffer:
        tips = '等待发送报价';
        break;
      case OrderStatusEnum.waitSend:
        if (seller) {
          tips = '等待发货';
        } else {
          tips = '等待卖家发货';
        }
        break;
      case OrderStatusEnum.waitReceive:
        if (seller) {
          tips = '等待收货';
        } else {
          tips = '交易暂挂中，请耐心等待';
        }
        break;
      case OrderStatusEnum.tradeSuccess:
        if (seller) {
          tips = '出售成功';
        } else {
          tips = '购买成功';
        }
        break;
      case OrderStatusEnum.tradeError:
        if (seller) {
          tips = '出售失败';
        } else {
          tips = '购买失败';
        }
        break;
    }
    return tips;
  }

  /*
  根据状态码获取购买记录的筛选项标题（对应有特殊显示可以针对处理）
  status 状态码
  seller 是否是卖家（如果不是买家就是卖家，个别情况展示有区别）
   */
  static String getFilterTitleByCode(OrderStatusEnum status, bool seller) {
    String title = getStatusTips(status, seller);

    // 购买记录筛选项 状态码为none时表示全部
    if (status == OrderStatusEnum.none) {
      title = '全部';
    }
    return title;
  }

  /*
  根据状态码获取出售记录的筛选项标题（对应有特殊显示可以针对处理）
  status 状态码
   */
  static String getSellerFilterTitleByCode(OrderStatusEnum status) {
    String title = getStatusTips(status, false);

    // 出售记录筛选项 状态码为none时表示全部
    if (status == OrderStatusEnum.none) {
      title = '全部';
    }
    return title;
  }
}

abstract class OrderUtils {
  static String orderBuyerTips(int? status) {
    if (status == null) {
      Flog('订单状态异常');
      return '';
    }
    String tips = '';
    switch (OrderStatusExtension.getEnumByCode(status)) {
      case OrderStatusEnum.none:
        Flog('订单状态异常');
        tips = '';
        break;
      case OrderStatusEnum.waitPay:
        tips = '待支付';
        break;
      case OrderStatusEnum.waitSend:
        tips = '待发货';
        break;
      case OrderStatusEnum.waitReceive:
        tips = '待收货';
        break;
      case OrderStatusEnum.tradeSuccess:
        tips = '购买成功';
        break;
      case OrderStatusEnum.tradeError:
        tips = '购买失败';
        break;
      case OrderStatusEnum.waitConfirmSendOffer:
        tips = '等待买家发起报价';
        break;
    }
    return tips;
  }

  /// 获取订单状态描述（1：待支付；2：待发货；3：待收货；4：已完成；5：发货失败；6：超时；）
  static String getStatusDescription(int? status) {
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

  /// 根据订单状态获取操作提示
  static String getSuggestOperation(int? status) {
    if (status == null) {
      return '无法操作';
    }
    switch (status) {
      case 1:
        return '立即支付';
      case 2:
        return '立即发货';
      case 3:
        return '立即收货';
      default:
        return '无法操作';
    }
  }

  /// 判断是否需要支付
  static bool checkIfNeedsPay(int? status) {
    return status == 1;
  }

  /// 判断是否需要发货
  static bool checkIfNeedsDeliver(int? status) {
    return status == 2;
  }

  /// 判断是否需要收货
  static bool checkIfNeedsReceive(int? status) {
    return status == 3;
  }

  /// 判断订单是否成功
  static bool checkIfSuccess(int? status) {
    return status == 4;
  }

  /// 判断订单是否失败
  static bool checkIfFailed(int? status) {
    return status == 5 || status == 6;
  }

  /// 判断是否需要计时
  static bool checkIfNeedsCounter(int? status) {
    return (status == 2 || status == 3);
  }

  /// 判断是否需要操作
  static bool checkIfNeedsOperate(int? status, {bool isBuyer = true}) {
    return (isBuyer &&
            (checkIfNeedsPay(status) || checkIfNeedsDeliver(status))) ||
        (!isBuyer && checkIfNeedsReceive(status));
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

  static String getTypeDescription(int? type) {
    if (type == null) {
      return '未知订单类型';
    }
    switch (type) {
      case 1:
        return '充值订单';
      case 2:
        return '体现订单';
      case 3:
        return '购买订单';
      case 4:
        return '出售订单';
      case 5:
        return '求购订单';
      case 6:
        return '供应订单';
      default:
        return '未知方式';
    }
  }
}
