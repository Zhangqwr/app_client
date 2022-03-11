import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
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
  bool get isSender => defaultUserModel.user != null
      ? defaultUserModel.user!.steamId == senderSteamId
      : false;

  /// 是否为需要收货（接收报价）的一方
  bool get isReceiver => defaultUserModel.user != null
      ? defaultUserModel.user!.steamId == receiverSteamId
      : false;

  /// 是否处于暂挂状态
  bool get isSuspending => tradeOfferStatus == 9;

  /// 是否在需要支付状态
  bool get isWaitingPay => orderStatus == 1;

  /// 是否在等待发货状态
  bool get isWaitingSend => orderStatus == 2;

  /// 是否处于等待收货状态
  bool get isWaitingReceive => orderStatus == 3;

  /// 订单是否成功结束
  bool get isSuccess => orderStatus == 4;

  /// 订单是否失败
  bool get isFailed => orderStatus == 5 || orderStatus == 6;

  /// 是否处于计时状态，超时后导致订单失败
  bool get isTimeLimited =>
      (isWaitingReceive || isWaitingSend) &&
      expireTime != null &&
      expireTime!.isAfter(DateTime.now());

  /// 订单类型的文字描述
  String getTypeDescription() {
    switch (type) {
      case 1:
        return '充值订单';
      case 2:
        return '提现订单';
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

  /// 状态的文字描述
  String getStatusDescription() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
        return '未知状态';
      case OrderStatusEnum.waitPay:
        return '等待支付';
      case OrderStatusEnum.waitConfirmSendOffer:
        return '等待发送报价';
      case OrderStatusEnum.waitSend:
        return isSeller ? '等待发货' : '等待卖家发货';
      case OrderStatusEnum.waitReceive:
        return isSuspending ? '交易暂挂中，请耐心等待' : '等待收货';
      case OrderStatusEnum.tradeSuccess:
        return isSeller ? '出售成功' : '购买成功';
      case OrderStatusEnum.tradeError:
        return isSeller ? '出售失败' : '购买失败';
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

  /// 获取操作订单的提示。如 立即支付、立即发货...
  String? getActionDescription() {
    final status = OrderStatusExtension.getEnumByCode(orderStatus);
    switch (status) {
      case OrderStatusEnum.none:
      case OrderStatusEnum.tradeSuccess:
      case OrderStatusEnum.tradeError:
        return null;
      case OrderStatusEnum.waitPay:
        return isBuyer ? '立即支付' : null;
      case OrderStatusEnum.waitConfirmSendOffer:
        return null;
      case OrderStatusEnum.waitSend:
        return isSender ? '立即发货' : null;
      case OrderStatusEnum.waitReceive:
        return isReceiver ? '立即收货' : null;
    }
  }
}
