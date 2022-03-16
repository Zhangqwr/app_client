import 'package:cs2go_app/utils/flutter_log.dart';

// 订单状态（轻易不要修改，修改时，需要全面考虑买家和卖家相关订单状态）
enum OrderStatusEnum {
  none, // 没有找到对应值（作为筛选项时，表示全部）
  waitPay, // 待支付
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
    switch (status) {
      case OrderStatusEnum.none:
        title = '全部';
        break;
      case OrderStatusEnum.waitPay:
        title = '等待支付';
        break;
      case OrderStatusEnum.waitSend:
        if (seller) {
          title = '等待发货';
        } else {
          title = '等待报价';
        }
        break;
      case OrderStatusEnum.waitReceive:
        title = '等待收货';
        break;
      case OrderStatusEnum.tradeSuccess:
        if (seller) {
          title = '出售成功';
        } else {
          title = '购买成功';
        }
        break;
      case OrderStatusEnum.tradeError:
        if (seller) {
          title = '出售失败';
        } else {
          title = '购买失败';
        }
        break;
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
