import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/cupertino.dart';

/// 订单状态。还需要考虑买卖双方视角，OrderBuyerStatus and OrderSellerStatus
enum OrderStatusEnum {
  waitPay, // 待支付
  waitSend, // 待发货（卖家）
  waitReceive, // 待收货（卖家状态）、交易暂挂（买家状态）
  successful, // 购买成功
  failed, // 购买失败
}

/// 用户作为买家对应的状态
/// 买家id == 登陆用户id, 使用receiverStatus字段
/// 收货方(买家、求购方)等待方状态: -1：等待完善资料 1：等待买家发送报价 2：等待卖家回应报价 3：等待卖家发送报价 4：等待买家回应报价 5：交易冻结、暂挂
enum OrderBuyerStatus {
  /// 等待用户填写详细资料
  needsMoreInfo,

  /// 我需要发送报价
  needsSend,

  /// 等待卖家回应
  waitSellerResponse,

  /// 等待卖家发送报价
  waitSellerSend,

  /// 我需要回应报价
  needsResponse,

  /// 交易暂挂
  suspending,
}

OrderBuyerStatus? getOrderBuyerStatus(int? status) {
  if (status == null) {
    return null;
  }
  switch (status) {
    case -1:
      return OrderBuyerStatus.needsMoreInfo;
    case 1:
      return OrderBuyerStatus.needsSend;
    case 2:
      return OrderBuyerStatus.waitSellerResponse;
    case 3:
      return OrderBuyerStatus.waitSellerSend;
    case 4:
      return OrderBuyerStatus.needsResponse;
    case 5:
      return OrderBuyerStatus.suspending;
    default:
      return null;
  }
}

/// 用户作为卖家对应的状态
/// 卖家id == 登陆用户id, 使用senderStatus字段
/// 发货方(卖家、供应方)等待状态: -1：等待完善资料 1：等待买家发送报价 2：等待卖家回应报价 3：等待令牌确认 4：等待买家回应报价 5：交易冻结、暂挂
/// 6：等待卖家报价（2022-5-16新加）
enum OrderSellerStatus {
  /// 等待用户填写详细资料
  needsMoreInfo,

  /// 买家需要发送报价
  waitBuyerSend,

  needsSend,

  /// 我需要回应报价
  needsResponse,

  /// 我需要确认令牌
  needsTokenConfirm,

  /// 等待买家回应报价
  waitBuyerResponse,

  /// 交易暂挂
  suspending,
}

OrderSellerStatus? getOrderSellerStatus(int? status) {
  if (status == null) {
    return null;
  }
  switch (status) {
    case -1:
      return OrderSellerStatus.needsMoreInfo;
    case 1:
      return OrderSellerStatus.waitBuyerSend;
    case 2:
      return OrderSellerStatus.needsResponse;
    case 3:
      return OrderSellerStatus.needsTokenConfirm;
    case 4:
      return OrderSellerStatus.waitBuyerResponse;
    case 5:
      return OrderSellerStatus.suspending;
    case 6:
      return OrderSellerStatus.needsSend;
    default:
      return null;
  }
}

extension OrderStatusExtension on OrderStatusEnum {
  // 订单状态码，需要跟OrderStatusEnum一一对应
  static const statusCodes = {
    OrderStatusEnum.waitPay: 1,
    OrderStatusEnum.waitSend: 2,
    OrderStatusEnum.waitReceive: 3,
    OrderStatusEnum.successful: 4,
    OrderStatusEnum.failed: 5,
  };

  // 获取订单状态对应的code
  int get statusCode {
    final status = statusCodes[this];

    if (status == null) {
      Log.d('订单状态值对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 获取对应类型的请求参数
  static OrderStatusEnum? getEnumByCode(int? code) {
    OrderStatusEnum? enumValue;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
        break;
      }
    }
    return enumValue;
  }

  /*
  根据订单状态获取tips
  status 订单状态
  seller 是否是卖家（如果不是买家就是卖家，个别情况展示有区别）
   */
  static String getStatusTips(
      BuildContext context, OrderStatusEnum status, bool seller) {
    String tips = '';
    switch (status) {
      case OrderStatusEnum.waitPay:
        tips = S.of(context).waitPay;
        break;
      case OrderStatusEnum.waitSend:
        if (seller) {
          tips = S.of(context).waitSend;
        } else {
          tips = S.of(context).waitSellerSend;
        }
        break;
      case OrderStatusEnum.waitReceive:
        if (seller) {
          tips = S.of(context).waitReceive;
        } else {
          tips = S.of(context).transactionSuspendWait;
        }
        break;
      case OrderStatusEnum.successful:
        if (seller) {
          tips = S.of(context).sellSuc;
        } else {
          tips = S.of(context).buySuc;
        }
        break;
      case OrderStatusEnum.failed:
        if (seller) {
          tips = S.of(context).sellError;
        } else {
          tips = S.of(context).buyError;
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
  static String getFilterTitleByCode(
      BuildContext context, OrderStatusEnum status, bool seller) {
    String title = getStatusTips(context, status, seller);

    // 购买记录筛选项 状态码为none时表示全部
    switch (status) {
      case OrderStatusEnum.waitPay:
        title = S.of(context).waitPay;
        break;
      case OrderStatusEnum.waitSend:
        if (seller) {
          title = S.of(context).waitSend;
        } else {
          title = S.of(context).waitOffer;
        }
        break;
      case OrderStatusEnum.waitReceive:
        title = S.of(context).waitReceive;
        break;
      case OrderStatusEnum.successful:
        if (seller) {
          title = S.of(context).sellSuc;
        } else {
          title = S.of(context).buySuc;
        }
        break;
      case OrderStatusEnum.failed:
        if (seller) {
          title = S.of(context).sellError;
        } else {
          title = S.of(context).buyError;
        }
        break;
    }
    return title;
  }

  /*
  根据状态码获取出售记录的筛选项标题（对应有特殊显示可以针对处理）
  status 状态码
   */
  static String getSellerFilterTitleByCode(
      BuildContext context, OrderStatusEnum status) {
    String title = getStatusTips(context, status, false);
    return title;
  }
}
