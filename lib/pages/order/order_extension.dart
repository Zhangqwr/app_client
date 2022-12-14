import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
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
    return (isBuyer &&
            getOrderBuyerStatus(receiverStatus) ==
                OrderBuyerStatus.needsSend) ||
        (isSeller &&
            getOrderSellerStatus(senderStatus) == OrderSellerStatus.needsSend);
  }

  /// 是否为需要收货（接收报价）的一方
  bool get isReceiver {
    return (isBuyer &&
            getOrderBuyerStatus(receiverStatus) ==
                OrderBuyerStatus.needsResponse) ||
        (isSeller &&
            getOrderSellerStatus(senderStatus) ==
                OrderSellerStatus.needsResponse);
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

  /// 订单是否已经完成。失败或成功都完成
  bool get isFinished => isSuccess || isFailed;

  /// 订单类型枚举
  OrderType? get typeEnum => OrderTypeExtension.getByNum(type);

  /// 是否为DQF订单
  bool get isDQFOrder => type == 6;

  bool get isPresentInTradeOfferCenter {
    final action = getTips().action;
    if (action == null) {
      return false;
    }
    return [
          OrderStatusActionType.sendTradeOffer,
          OrderStatusActionType.confirmTradeOffer,
        ].indexOf(action) >=
        0;
  }

  /// 是否处于计时状态，超时后导致订单失败
  bool get isTimeLimited => expireSeconds > 0;

  /// 是否可以取消
  bool get isCancellable =>
      DateTime.now().difference(createTime).inSeconds >
      ConfigStore.instance.cancelOrderDelayByNumber;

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
      case 8:
        return "True Money";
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
                hintLabel: S.current.waitPay,
                actionLabel: S.current.continuePay,
                action: OrderStatusActionType.continueToPay)
            : OrderStatusTips(hintLabel: S.current.waitBuyerPay);
      case OrderStatusEnum.waitSend:
      case OrderStatusEnum.waitReceive:
        if (isWaitingCheck) {
          return OrderStatusTips(hintLabel: S.current.pleaseWaitOfferCheck);
        }
        if (isBuyer) {
          /// 买家状态
          final status = getOrderBuyerStatus(receiverStatus);
          if (status == null) {
            return OrderStatusTips();
          }
          switch (status) {
            case OrderBuyerStatus.needsMoreInfo:
              return OrderStatusTips(
                  hintLabel: S.current.pleaseFillYourInfos,
                  actionLabel: S.current.fillInfo,
                  action: OrderStatusActionType.fillInfo);
            case OrderBuyerStatus.needsSend:
              return OrderStatusTips(
                  hintLabel: S.current.waitYourOffer,
                  actionLabel: S.current.sendTradeOffer,
                  action: OrderStatusActionType.sendTradeOffer);
            case OrderBuyerStatus.waitSellerResponse:
              return OrderStatusTips(
                hintLabel: S.current.waitingSellerResponseOffer,
                actionLabel: S.current.cancelOrder,
                action: OrderStatusActionType.cancelOrder,
              );
            case OrderBuyerStatus.waitSellerSend:
              return OrderStatusTips(
                hintLabel: S.current.waitingSellerOffer,
                actionLabel: S.current.cancelOrder,
                action: OrderStatusActionType.cancelOrder,
              );
            case OrderBuyerStatus.needsResponse:
              return OrderStatusTips(
                  hintLabel: S.current.waitingYouResponseOffer,
                  actionLabel: S.current.responseOffer,
                  action: OrderStatusActionType.confirmTradeOffer);
            case OrderBuyerStatus.suspending:
              return OrderStatusTips(
                  hintLabel: S.current.transactionSuspendWait);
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
                  hintLabel: S.current.pleaseFillYourInfos,
                  actionLabel: S.current.fillInfo,
                  action: OrderStatusActionType.fillInfo);
            case OrderSellerStatus.waitBuyerSend:
              return OrderStatusTips(hintLabel: S.current.waitBuyerOffer);
            case OrderSellerStatus.needsResponse:
              return OrderStatusTips(
                  hintLabel: S.current.waitingYouResponseOffer,
                  actionLabel: S.current.responseOffer,
                  action: OrderStatusActionType.confirmTradeOffer);
            case OrderSellerStatus.needsTokenConfirm:
              return OrderStatusTips(
                  hintLabel: S.current.waitingYouConfirmToken,
                  actionLabel: S.current.confirmToken,
                  action: OrderStatusActionType.confirmToken);
            case OrderSellerStatus.waitBuyerResponse:
              return OrderStatusTips(
                  hintLabel: S.current.waitingBuyerResponseOffer);
            case OrderSellerStatus.suspending:
              return OrderStatusTips(
                  hintLabel: S.current.transactionSuspendWait);
            case OrderSellerStatus.needsSend:
              return OrderStatusTips(
                  hintLabel: S.current.waitYourOffer,
                  actionLabel: S.current.sendTradeOffer,
                  action: OrderStatusActionType.sendTradeOffer);
          }
        }
        return OrderStatusTips();
      case OrderStatusEnum.successful:
        switch (typeEnum) {
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(hintLabel: S.current.buySuc)
                : OrderStatusTips(hintLabel: S.current.sellSuc);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(hintLabel: S.current.wantSuc)
                : OrderStatusTips(hintLabel: S.current.supplySuc);

          default:
            return OrderStatusTips();
        }
      case OrderStatusEnum.failed:
        switch (typeEnum) {
          case OrderType.market:
            // 购买订单
            return isBuyer
                ? OrderStatusTips(hintLabel: S.current.buyError)
                : OrderStatusTips(hintLabel: S.current.sellError);
          case OrderType.want:
            // 求购订单
            return isBuyer
                ? OrderStatusTips(hintLabel: S.current.wantError)
                : OrderStatusTips(hintLabel: S.current.supplyError);
          default:
            return OrderStatusTips();
        }
    }
  }
}
