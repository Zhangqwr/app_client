import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/flutter_log.dart';

/// 订单失败原因。参考 https://git.code.tencent.com/durian/openapi/blob/master/doc/FailedCode.md
enum OrderFailReason {
  none, // 没有找到对应值
  payTimeout, // 付款超时	[optional]
  sendTradeOfferTimeout, // 发起报价超时	[optional]
  steamAccountError, // steam账号无法交易	[optional]
  steamTradeUrlError, // steam trade url失效	[optional]
  steamApiKeyError, // steam api key失效	[optional]
  steamInventoryNotExists, // .steam饰品不存在	[optional]
  steamInventoryPrivate, // steam库存不公开	[optional]
  sellerCancelTrade, // 卖家取消报价	[optional]
  buyerCancelTrade, // 买家取消报价	[optional]
  sellerShipTimeout, // 卖家发货超时	[optional]
  hangUp, // 交易暂挂中	[optional]
  tradeError, // 交易异常	[optional]
  buyerSendOfferTimeout, // 买家报价超时	[optional]
  buyerSendOfferFailed, // 买家发送报价失败	[optional]
  buyerReceiveTimeout, // 买家收获超时	[optional]
  buyerAccountError, // 买家账号异常	[optional]
  sellerAccountError,
  buyerCancelOrder,
  sellerCancelOrder
}

extension CommonFailCodeStatusExtension on OrderFailReason {
  // 错误状态码，需要跟CommonFailCode一一对应
  static const statusCodes = {
    OrderFailReason.none: 0, // 没有找到对应值
    OrderFailReason.payTimeout: 1, // 付款超时	[optional]
    OrderFailReason.sendTradeOfferTimeout: 2, // 发起报价超时	[optional]
    OrderFailReason.steamAccountError: 3, // steam账号无法交易	[optional]
    OrderFailReason.steamTradeUrlError: 4, // steam trade url失效	[optional]
    OrderFailReason.steamApiKeyError: 5, // steam api key失效	[optional]
    OrderFailReason.steamInventoryNotExists: 6, // .steam饰品不存在	[optional]
    OrderFailReason.steamInventoryPrivate: 7, // steam库存不公开	[optional]
    OrderFailReason.sellerCancelTrade: 8, // 卖家取消报价	[optional]
    OrderFailReason.buyerCancelTrade: 9, // 买家取消报价	[optional]
    OrderFailReason.sellerShipTimeout: 10, // 卖家发货超时	[optional]
    OrderFailReason.hangUp: 11, // 交易暂挂中	[optional]
    OrderFailReason.tradeError: 12, // 交易异常	[optional]
    OrderFailReason.buyerSendOfferTimeout: 13, // 买家报价超时	[optional]
    OrderFailReason.buyerSendOfferFailed: 14, // 买家发送报价失败	[optional]
    OrderFailReason.buyerReceiveTimeout: 15, // 买家收获超时	[optional]
    OrderFailReason.buyerAccountError: 16, // 买家账号异常	[optional]
    OrderFailReason.sellerAccountError: 17, // 17.卖家账号异常
    OrderFailReason.buyerCancelOrder: 22,
    OrderFailReason.sellerCancelOrder: 23,
  };

  // 获取错误状态对应的code
  int get statusCode {
    final status = statusCodes[this];

    if (status == null) {
      Log.d('错误状态值对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 获取对应类型的请求参数
  static OrderFailReason getEnumByCode(int? code) {
    OrderFailReason enumValue = OrderFailReason.none;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
      }
    }
    if (enumValue == OrderFailReason.none) {
      Log.d('错误状态值对应有误');
    }
    return enumValue;
  }

  /*
  根据code获取错误描述
  int code int类型错误码
   */
  static String getErrorDescByCode(int? code) {
    return getErrorDescByCodeEnum(getEnumByCode(code));
  }

  /*
  根据code获取错误描述
  CommonFailCode code 枚举类型错误码
   */
  static String getErrorDescByCodeEnum(OrderFailReason code) {
    switch (code) {
      case OrderFailReason.none:
        return S.current.unknownError;
      case OrderFailReason.payTimeout:
        return S.current.payTimeout;
      case OrderFailReason.sendTradeOfferTimeout:
        return S.current.sendTradeOfferTimeout;
      case OrderFailReason.steamAccountError:
        return S.current.steamAccountError;
      case OrderFailReason.steamTradeUrlError:
        return S.current.steamTradeUrlError;
      case OrderFailReason.steamApiKeyError:
        return S.current.steamApiKeyError;
      case OrderFailReason.steamInventoryNotExists:
        return S.current.steamInventoryNotExists;
      case OrderFailReason.steamInventoryPrivate:
        return S.current.steamInventoryPrivate;
      case OrderFailReason.sellerCancelTrade:
        return S.current.sellerCancelTrade;
      case OrderFailReason.buyerCancelTrade:
        return S.current.buyerCancelTrade;
      case OrderFailReason.sellerShipTimeout:
        return S.current.sellerShipTimeout;
      case OrderFailReason.hangUp:
        return S.current.transactionSuspendWait;
      case OrderFailReason.tradeError:
        return S.current.tradeError;
      case OrderFailReason.buyerSendOfferTimeout:
        return S.current.buyerSendOfferTimeout;
      case OrderFailReason.buyerSendOfferFailed:
        return S.current.buyerSendOfferFailed;
      case OrderFailReason.buyerReceiveTimeout:
        return S.current.buyerReceiveTimeout;
      case OrderFailReason.buyerAccountError:
        return S.current.buyerAccountError;
      case OrderFailReason.sellerAccountError:
        return S.current.sellerAccountError;
      case OrderFailReason.buyerCancelOrder:
        return S.current.buyerCancelOrder;
      case OrderFailReason.sellerCancelOrder:
        return S.current.sellerCancelOrder;
    }
  }
}
