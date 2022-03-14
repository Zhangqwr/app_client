import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/order/order_type.dart';
import 'package:openapi/openapi.dart';

extension OrderExtension on Order {
  /// 登陆用户是否为买家
  bool get isBuyer => defaultUserModel.user != null
      ? defaultUserModel.user!.id == buyerId
      : false;

  /// 登陆用户是否为卖家
  bool get isSeller => defaultUserModel.user != null
      ? defaultUserModel.user!.id == sellerId
      : false;

  /// 是否为需要发货（发送报价）的一方
  bool get isSender {
    // 商城买卖订单：买家发报价，卖家收报价
    // 求购订单：卖家发报价、买家收报价
    switch (type) {
      case 3:
        // 购买订单
        return isBuyer;
      case 5:
        // 求购订单
        return isSeller;
      default:
        return false;
    }
  }

  /// 是否为需要收货（接收报价）的一方
  bool get isReceiver {
    // 商城买卖订单：买家发报价，卖家收报价
    // 求购订单：卖家发报价、买家收报价
    switch (type) {
      case 3:
        // 购买订单
        return isSeller;
      case 5:
        // 求购订单
        return isBuyer;
      default:
        return false;
    }
  }

  /// 是否处于暂挂状态
  bool get isSuspending => tradeOfferStatus == 9;

  /// 是否在需要支付状态
  bool get isWaitingPay => orderStatus == 1;

  /// 是否在等待发货状态（发起报价）
  bool get isWaitingSend => orderStatus == 2;

  /// 是否处于等待收货状态（接受报价）
  bool get isWaitingReceive => orderStatus == 3;

  /// 订单是否成功结束
  bool get isSuccess => orderStatus == 4;

  /// 订单是否失败
  bool get isFailed => orderStatus == 5 || orderStatus == 6;

  /// 订单类型枚举
  OrderType get typeEnum => OrderTypeExtension.getByNum(type);

  /// 是否处于计时状态，超时后导致订单失败
  bool get isTimeLimited =>
      (isWaitingReceive || isWaitingSend) &&
      expireTime != null &&
      expireTime!.isAfter(DateTime.now());

  /// 订单类型的文字描述
  String getTypeDescription() {
    switch (typeEnum) {
      case OrderType.market:
        return isBuyer ? '购买订单' : '出售订单';
      case OrderType.want:
        return isBuyer ? '求购订单' : '供应订单';
      case OrderType.none:
        return '未知订单类型';
    }
  }

  /// 支付方式文字描述
  String getPayDescription() {
    switch (payType) {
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

  /// 状态的文字描述
  String? getStatusDescription() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
        return null;
      case OrderStatusEnum.waitPay:
        return isBuyer ? null : '等待买家支付';
      case OrderStatusEnum.waitSend:
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isBuyer ? null : '等待买家报价';
          case OrderType.want:
            // 求购订单
            return isBuyer ? '等待卖方报价' : '等待您发货';
        }
      case OrderStatusEnum.waitReceive:
        if (isSuspending) {
          return '交易暂挂中，请耐心等待';
        }
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isBuyer ? '等待卖家发货' : '等待您发货';
          case OrderType.want:
            // 求购订单
            return isBuyer ? '等待您收货' : '等待买家收货';
        }
      case OrderStatusEnum.tradeSuccess:
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isBuyer ? '购买成功' : '出售成功';
          case OrderType.want:
            // 求购订单
            return isBuyer ? '求购成功' : '供应成功';
        }
      case OrderStatusEnum.tradeError:
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isBuyer ? '购买失败' : '出售失败';
          case OrderType.want:
            // 求购订单
            return isBuyer ? '求购失败' : '供应失败';
        }
    }
  }

  /// 获取操作订单的提示。如 立即支付、立即发货...
  String? getActionDescription() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
      case OrderStatusEnum.tradeSuccess:
      case OrderStatusEnum.tradeError:
        return null;
      case OrderStatusEnum.waitPay:
        return isBuyer ? '继续支付' : null;
      case OrderStatusEnum.waitSend:
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isBuyer ? '立即发送报价' : null;
          case OrderType.want:
            // 求购订单
            return isSeller ? '立即发送报价' : null;
        }
      case OrderStatusEnum.waitReceive:
        if (isSuspending) {
          return null;
        }
        switch (typeEnum) {
          case OrderType.none:
            return null;
          case OrderType.market:
            // 购买订单
            return isSeller ? '前往steam发货' : null;
          case OrderType.want:
            // 求购订单
            return isBuyer ? '立即收货' : null;
        }
    }
  }

  // 获取订单操作按钮类型
  OrderStatusActionType get actionType {
    OrderStatusActionType actionType = OrderStatusActionType.none;

    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.waitPay:
        // 等待付款：需要确认谁需要付款按钮
        // 买家需要支付按钮
        if (isBuyer) {
          actionType = OrderStatusActionType.continueToPay;
        }
        break;
      case OrderStatusEnum.waitSend:
        // 待发货：需要确认谁需要发送报价按钮
        // 待发报价id有效
        if (tradeSender > 0) {
          // 是买家&需要买家发报价
          if (isBuyer && tradeSender == buyerId) {
            actionType = OrderStatusActionType.sendQuotation;
          }
          // 是卖家&需要卖家发报价
          if (isSeller && tradeSender == sellerId) {
            actionType = OrderStatusActionType.sendQuotation;
          }
        }
        break;
      case OrderStatusEnum.waitReceive:
        // 待收货：需要确认谁需要确认报价
        // 待发报价id有效
        if (tradeSender > 0) {
          // 是买家&需要买家确认报价
          if (isBuyer && tradeSender == buyerId) {
            actionType = OrderStatusActionType.confirmQuotation;
          }
          // 是卖家&需要卖家确认报价
          if (isSeller && tradeSender == sellerId) {
            actionType = OrderStatusActionType.confirmQuotation;
          }
        }
        break;
      case OrderStatusEnum.tradeSuccess:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.tradeError:
        // TODO: Handle this case.
        break;
    }

    return actionType;
  }
}
