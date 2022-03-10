import 'package:cs2go_app/utils/flutter_log.dart';

// api 统一的FailCode对应码
enum CommonFailCode {
  none, // 没有找到对应值
  payTimeout, // 付款超时	[optional]
  tradeOfferTimeout, // 发起报价超时	[optional]
  steamAccountError, // steam账号无法交易	[optional]
  steamTradeUrlError, // steam trade url失效	[optional]
  steamApiKeyError, // steam api key失效	[optional]
  steamInventoryNotExists, // .steam饰品不存在	[optional]
  steamInventoryPrivate, // steam库存不公开	[optional]
  senderCancelTrade, // 卖家取消报价	[optional]
  receiverCancelTrade, // 买家取消报价	[optional]
  senderShipTimeout, // 卖家发货超时	[optional]
  hangUp, // 交易暂挂中	[optional]
  tradeError, // 交易异常	[optional]
  buyerSendOfferTimeout, // 买家报价超时	[optional]
  buyerSendOfferFailed, // 买家发送报价失败	[optional]
  buyerReceiveTimeout, // 买家收获超时	[optional]
  buyerAccountError, // 买家账号异常	[optional]

}

extension CommonFailCodeStatusExtension on CommonFailCode {
  // 错误状态码，需要跟CommonFailCode一一对应
  static const statusCodes = {
    CommonFailCode.none: 0, // 没有找到对应值
    CommonFailCode.payTimeout: 1, // 付款超时	[optional]
    CommonFailCode.tradeOfferTimeout: 2, // 发起报价超时	[optional]
    CommonFailCode.steamAccountError: 3, // steam账号无法交易	[optional]
    CommonFailCode.steamTradeUrlError: 4, // steam trade url失效	[optional]
    CommonFailCode.steamApiKeyError: 5, // steam api key失效	[optional]
    CommonFailCode.steamInventoryNotExists: 6, // .steam饰品不存在	[optional]
    CommonFailCode.steamInventoryPrivate: 7, // steam库存不公开	[optional]
    CommonFailCode.senderCancelTrade: 8, // 卖家取消报价	[optional]
    CommonFailCode.receiverCancelTrade: 9, // 买家取消报价	[optional]
    CommonFailCode.senderShipTimeout: 10, // 卖家发货超时	[optional]
    CommonFailCode.hangUp: 11, // 交易暂挂中	[optional]
    CommonFailCode.tradeError: 12, // 交易异常	[optional]
    CommonFailCode.buyerSendOfferTimeout: 13, // 买家报价超时	[optional]
    CommonFailCode.buyerSendOfferFailed: 14, // 买家发送报价失败	[optional]
    CommonFailCode.buyerReceiveTimeout: 15, // 买家收获超时	[optional]
    CommonFailCode.buyerAccountError: 16, // 买家账号异常	[optional]
  };

  // 获取错误状态对应的code
  int get statusCode {
    final status = statusCodes[this];

    if (status == null) {
      Flog('错误状态值对应有误');
      return 0;
    } else {
      return status;
    }
  }

  // 获取对应类型的请求参数
  static CommonFailCode getEnumByCode(int code) {
    CommonFailCode enumValue = CommonFailCode.none;
    for (final key in statusCodes.keys) {
      if (statusCodes[key] == code) {
        enumValue = key;
        break;
      }
    }
    if (enumValue == CommonFailCode.none) {
      Flog('错误状态值对应有误');
    }
    return enumValue;
  }

  /*
  根据code获取错误描述
  int code int类型错误码
   */
  static String getErrorDescByCode(int code) {
    return getErrorDescByCodeEnum(getEnumByCode(code));
  }

  /*
  根据code获取错误描述
  CommonFailCode code 枚举类型错误码
   */
  static String getErrorDescByCodeEnum(CommonFailCode code) {
    String desc = '';
    switch (code) {
      case CommonFailCode.none:
        desc = '';
        break;
      case CommonFailCode.payTimeout:
        desc = '付款超时';
        break;
      case CommonFailCode.tradeOfferTimeout:
        desc = '发起报价超时';
        break;
      case CommonFailCode.steamAccountError:
        desc = 'steam账号无法交易';
        break;
      case CommonFailCode.steamTradeUrlError:
        desc = 'steam trade url失效';
        break;
      case CommonFailCode.steamApiKeyError:
        desc = 'steam api key失效';
        break;
      case CommonFailCode.steamInventoryNotExists:
        desc = 'steam饰品不存在';
        break;
      case CommonFailCode.steamInventoryPrivate:
        desc = 'steam库存不公开';
        break;
      case CommonFailCode.senderCancelTrade:
        desc = '卖家取消报价';
        break;
      case CommonFailCode.receiverCancelTrade:
        desc = '买家取消报价';
        break;
      case CommonFailCode.senderShipTimeout:
        desc = '卖家发货超时';
        break;
      case CommonFailCode.hangUp:
        desc = '交易暂挂中';
        break;
      case CommonFailCode.tradeError:
        desc = '交易异常';
        break;
      case CommonFailCode.buyerSendOfferTimeout:
        desc = '买家报价超时';
        break;
      case CommonFailCode.buyerSendOfferFailed:
        desc = '买家发送报价失败';
        break;
      case CommonFailCode.buyerReceiveTimeout:
        desc = '买家收获超时';
        break;
      case CommonFailCode.buyerAccountError:
        desc = '买家账号异常';
        break;
    }
    return desc;
  }
}
