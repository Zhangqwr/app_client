import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_state_tips.dart';
import 'package:cs2go_app/pages/order/order_status_action_enum.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/order/order_type.dart';
import 'package:flutter/material.dart';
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
    return defaultUserModel.user != null
        ? (OrderStatusExtension.getEnumByCode(orderStatus) ==
                OrderStatusEnum.waitSend &&
            tradeSender == defaultUserModel.user!.id)
        : false;
  }

  /// 是否为需要收货（接收报价）的一方
  bool get isReceiver {
    return defaultUserModel.user != null
        ? (OrderStatusExtension.getEnumByCode(orderStatus) ==
                OrderStatusEnum.waitReceive &&
            tradeSender == defaultUserModel.user!.id)
        : false;
  }

  /// 是否处于暂挂状态
  bool get isSuspending => senderStatus == 5 || receiverStatus == 5;

  /// 确认令牌中
  bool get isTokenConforming => senderStatus == 3 && isSeller;

  /// 是否在需要支付状态
  bool get isWaitingPay => orderStatus == 1;

  /// 是否在等待发货状态（发起报价）
  bool get isWaitingSend => orderStatus == 2 && isSender && offerSentType == 0;

  /// 是否处于等待收货状态（接受报价）
  bool get isWaitingReceive => orderStatus == 3 && isReceiver;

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
  String getTypeDescription(BuildContext context) {
    switch (typeEnum) {
      case OrderType.market:
        return isBuyer ? S.of(context).buyOrder : S.of(context).sellOrder;
      case OrderType.want:
        return isBuyer ? S.of(context).wantOrder : S.of(context).supplyOrder;
      case OrderType.none:
        return S.of(context).unknownOrderType;
    }
  }

  /// 支付方式文字描述
  String getPayDescription(BuildContext context) {
    switch (payType) {
      case 0:
        return S.of(context).balancePay;
      case 1:
        return S.of(context).aliPay;
      case 2:
        return S.of(context).wechatPay;
      default:
        return S.of(context).unknownWay;
    }
  }

  /// 获取该订单的状态提示以及对于的可操作项目
  OrderStatusTips getTips(BuildContext context) {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
        return OrderStatusTips();
      case OrderStatusEnum.waitPay:

        /// 待支付状态
        return isBuyer
            ? OrderStatusTips(
                label: S.of(context).continuePay,
                action: S.of(context).continuePay)
            : OrderStatusTips(label: S.of(context).waitBuyerPay);
      case OrderStatusEnum.waitSend:

        /// 是发报价的一方
        if (isSender) {
          /// 买家发
          if (isBuyer) {
            return OrderStatusTips(
                label: S.of(context).waitYourOffer,
                action: S.of(context).immediatelySendOffer);
          }

          /// 卖家发
          return OrderStatusTips(
              label: S.of(context).waitYourSend,
              action: S.of(context).immediatelySendOffer);
        }

        /// 接收报价的一方，只需等待。但
        /// 不同类型订单，提示文案不同
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            return OrderStatusTips(label: S.of(context).waitBuyerOffer);
          case OrderType.want:
            return OrderStatusTips(label: S.of(context).waitSellerSend);
        }
      case OrderStatusEnum.waitReceive:
        if (isSuspending) {
          return OrderStatusTips(label: S.of(context).transactionSuspendWait);
        }

        /// 确认令牌中。卖方才需要确认
        if (isTokenConforming) {
          return OrderStatusTips(
              label: S.of(context).waitYouConfirmOffer,
              action: S.of(context).turnToConfirm);
        }

        /// 是接收方
        if (isReceiver) {
          /// 买方收
          if (isBuyer) {
            return OrderStatusTips(
                label: S.of(context).waitYourReceive,
                action: S.of(context).immediatelyReceive);
          }

          /// 卖方收
          return OrderStatusTips(
              label: S.of(context).waitYourSend,
              action: S.of(context).turnToSteamSend);
        }

        /// 发报价的一方，只需等待。但
        /// 不同类型订单，提示文案不同
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            return OrderStatusTips(label: S.of(context).waitSellerSend);
          case OrderType.want:
            return OrderStatusTips(label: S.of(context).waitBuyerReceive);
        }
      case OrderStatusEnum.tradeSuccess:
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: S.of(context).buySuc)
                : OrderStatusTips(label: S.of(context).sellSuc);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: S.of(context).wantSuc)
                : OrderStatusTips(label: S.of(context).supplySuc);
        }
      case OrderStatusEnum.tradeError:
        switch (typeEnum) {
          case OrderType.none:
            return OrderStatusTips();
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: S.of(context).buyError)
                : OrderStatusTips(label: S.of(context).sellError);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: S.of(context).wantError)
                : OrderStatusTips(label: S.of(context).supplyError);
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
