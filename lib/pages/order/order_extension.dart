import 'package:cs2go_app/generated/l10n.dart';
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

  /// 是否在等待报价检查状态
  bool get isWaitingCheck => orderStatus == 2 && isSender && offerSentType == 2;

  /// 订单是否成功结束
  bool get isSuccess => orderStatus == 4;

  /// 订单是否失败
  bool get isFailed => orderStatus == 5 || orderStatus == 6;

  /// 订单类型枚举
  OrderType? get typeEnum => OrderTypeExtension.getByNum(type);

  /// 是否处于计时状态，超时后导致订单失败
  bool get isTimeLimited =>
      (isWaitingReceive || isWaitingSend) &&
      expireTime != null &&
      expireTime!.isAfter(DateTime.now());

  /// 订单类型的文字描述
  String getTypeDescription() {
    switch (typeEnum) {
      case OrderType.market:
        return isBuyer ? S.current.buyOrder : S.current.sellOrder;
      case OrderType.want:
        return isBuyer ? S.current.wantOrder : S.current.supplyOrder;
      default:
        return S.current.unknownOrderType;
    }
  }

  /// 支付方式文字描述
  String getPayDescription() {
    switch (payType) {
      case 0:
        return S.current.balancePay;
      case 1:
        return S.current.aliPay;
      case 2:
        return S.current.wechatPay;
      case 3:
        return S.current.applePay;
      case 4:
        return "Prompt Pay";
      default:
        return S.current.unknownWay;
    }
  }

  /// 获取该订单的状态提示以及对于的可操作项目
  OrderStatusTips getTips() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    if (status == null) {
      return OrderStatusTips();
    }
    switch (status) {
      case OrderStatusEnum.waitPay:

        /// 待支付状态
        return isBuyer
            ? OrderStatusTips(
                label: S.current.continuePay, action: S.current.continuePay)
            : OrderStatusTips(label: S.current.waitBuyerPay);
      case OrderStatusEnum.waitSend:
      case OrderStatusEnum.waitReceive:
        if (isBuyer) {
          /// 买家状态
          final status = getOrderBuyerStatus(receiverStatus);
          if (status == null) {
            return OrderStatusTips();
          }
          switch (status) {
            case OrderBuyerStatus.needsMoreInfo:
              return OrderStatusTips(
                  label: S.current.pleaseFillYourInfos,
                  action: S.current.fillInfo);
            case OrderBuyerStatus.needsSend:
              return OrderStatusTips(
                  label: S.current.waitYourOffer,
                  action: S.current.sendTradeOffer);
            case OrderBuyerStatus.waitSellerResponse:
              return OrderStatusTips(
                  label: S.current.waitingSellerResponseOffer);
            case OrderBuyerStatus.waitSellerSend:
              return OrderStatusTips(label: S.current.waitingSellerOffer);
            case OrderBuyerStatus.needsResponse:
              return OrderStatusTips(
                  label: S.current.waitingYouResponseOffer,
                  action: S.current.responseOffer);
            case OrderBuyerStatus.suspending:
              return OrderStatusTips(label: S.current.transactionSuspendWait);
          }
        } else if (isSeller) {
          /// 卖家状态
          final status = getOrderSellerStatus(senderStatus);
          if (status == null) {
            return OrderStatusTips();
          }
          switch (status) {
            case OrderSellerStatus.needsMoreInfo:
              return OrderStatusTips(
                  label: S.current.pleaseFillYourInfos,
                  action: S.current.fillInfo);
            case OrderSellerStatus.waitBuyerSend:
              return OrderStatusTips(label: S.current.waitBuyerOffer);
            case OrderSellerStatus.needsResponse:
              return OrderStatusTips(
                  label: S.current.waitingYouResponseOffer,
                  action: S.current.responseOffer);
            case OrderSellerStatus.needsTokenConfirm:
              return OrderStatusTips(
                  label: S.current.waitingYouConfirmToken,
                  action: S.current.confirmToken);
            case OrderSellerStatus.waitBuyerResponse:
              return OrderStatusTips(
                  label: S.current.waitingBuyerResponseOffer);
            case OrderSellerStatus.suspending:
              return OrderStatusTips(label: S.current.transactionSuspendWait);
          }
        }
        return OrderStatusTips();
      case OrderStatusEnum.successful:
        switch (typeEnum) {
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: S.current.buySuc)
                : OrderStatusTips(label: S.current.sellSuc);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: S.current.wantSuc)
                : OrderStatusTips(label: S.current.supplySuc);

          default:
            return OrderStatusTips();
        }
      case OrderStatusEnum.failed:
        switch (typeEnum) {
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(label: S.current.buyError)
                : OrderStatusTips(label: S.current.sellError);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(label: S.current.wantError)
                : OrderStatusTips(label: S.current.supplyError);
          default:
            return OrderStatusTips();
        }
    }
  }

  // 获取订单操作按钮类型
  OrderStatusActionType get actionType {
    OrderStatusActionType actionType = OrderStatusActionType.none;

    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    if (status == null) {
      return actionType;
    }
    switch (status) {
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
      case OrderStatusEnum.successful:
        // TODO: Handle this case.
        break;
      case OrderStatusEnum.failed:
        // TODO: Handle this case.
        break;
    }

    return actionType;
  }
}
