import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_state_tips.dart';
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
    switch (typeEnum) {
      case OrderType.none:
        return false;
      case OrderType.market:
        return isBuyer;
      case OrderType.want:
        return isSeller;
    }
  }

  /// 是否为需要收货（接收报价）的一方
  bool get isReceiver {
    // 商城买卖订单：买家发报价，卖家收报价
    // 求购订单：卖家发报价、买家收报价
    switch (typeEnum) {
      case OrderType.none:
        return false;
      case OrderType.market:
        // 购买订单
        return isSeller;
      case OrderType.want:
        // 求购订单
        return isBuyer;
    }
  }

  /// 是否处于暂挂状态
  bool get isSuspending => tradeOfferStatus == 11;

  /// 确认令牌中
  bool get isTokenConforming => tradeOfferStatus == 9;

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

  OrderStatusTips getTips() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:

        /// 未知状态
        return OrderStatusTips();
      case OrderStatusEnum.waitPay:

        /// 待支付状态
        return isBuyer
            ? OrderStatusTips(action: '继续支付')
            : OrderStatusTips(label: '等待买家支付');
      case OrderStatusEnum.waitSend:

        /// 代发货状态
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            return isSender
                ? OrderStatusTips(action: '立即发送报价')
                : OrderStatusTips(label: '等待${isBuyer ? '卖' : '买'}方报价');
          case OrderType.want:
            return isSender
                ? OrderStatusTips(label: '等待您发货', action: '立即发送报价')
                : OrderStatusTips(label: '等待${isBuyer ? '卖' : '买'}方报价');
        }
      case OrderStatusEnum.waitReceive:

        /// 待收货状态
        if (isSuspending) {
          return OrderStatusTips(label: '交易暂挂中，请耐心等待');
        }

        /// 确认令牌中。卖方才需要确认
        if (isTokenConforming && isSeller) {
          return OrderStatusTips(label: '等待您确认报价', action: '前往令牌确认');
        }

        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            return isReceiver
                ? OrderStatusTips(label: '等待您发货', action: '前往steam发货')
                : OrderStatusTips(label: '等待${isBuyer ? '卖' : '买'}家发货');
          case OrderType.want:
            return isReceiver
                ? OrderStatusTips(label: '等待您收货', action: '立即收货')
                : OrderStatusTips(label: '等待${isBuyer ? '卖' : '买'}家收货');
        }
      case OrderStatusEnum.tradeSuccess:

        /// 交易成功
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: '购买成功')
                : OrderStatusTips(label: '出售成功');
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: '求购成功')
                : OrderStatusTips(label: '供应成功');
        }
      case OrderStatusEnum.tradeError:

        /// 交易失败
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: '购买失败')
                : OrderStatusTips(label: '出售失败');
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: '求购失败')
                : OrderStatusTips(label: '供应失败');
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
