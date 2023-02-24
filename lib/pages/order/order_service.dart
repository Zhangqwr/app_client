import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:openapi/openapi.dart';

/// 负责发送报价的一端
enum OrderTradeOfferSender {
  client,
  server,
}

abstract class OrderService {
  /// 获取哪端负责发送报价
  /// 抛出异常：http错误 或 服务器业务出错时的具体响应
  static Future<OrderTradeOfferSender> getOrderTradeOfferSender(
      String orderId) async {
    Openapi a = BaseNetWork.instance.openapiLongTime;
    final resp = await a.getMarketApi().confirmTrade(
          confirmTrade: ConfirmTrade(
            (b) => b
              ..orderId = orderId
              ..web = kIsWeb ? 1 : 0,
          ),
        );
    if (resp.data?.code != 0) {
      throw resp;
    }
    return resp.data?.data?.offerSentType == 2
        ? OrderTradeOfferSender.client
        : OrderTradeOfferSender.server;
  }

  /// 获取发送报价的基本信息。目前每个订单只能调用一次
  /// 抛出异常：http错误 或 服务器业务出错时的具体响应
  static Future<TradeOfferRequest> prepareSendingTradeOffer(
      String orderId) async {
    final resp = await BaseNetWork.instance.openapi
        .getTradeOfferApi()
        .tradeOfferRequestByOrder(orderId: orderId, clientType: 2);
    if (resp.data?.code != 0) {
      throw resp;
    }
    return resp.data!.data!;
  }

  /// 发送报价。
  /// 使用之前先通过[prepareSendingTradeOffer]获取参数
  static Future<bool> sendOrderTradeOffer({
    required String orderId,
    required TradeOfferRequest metaData,
    required bool isBuy,
  }) async {
    final tradeOfferType = isBuy ? 1 : 2;
    final orderIds = orderId.split(",");
    String? sendTradeOfferResponse;

    /// 发送报价，不管是否成功，都通知服务器
    /// 最终以服务器返回结构为准
    try {
      sendTradeOfferResponse = await SteamUtils.sendSteamTradeOfferByRequest(
        orderIds,
        tradeOfferType,
        metaData,
      );
      return _reportSendTradeOfferResponse(sendTradeOfferResponse,
          tradeOfferType: tradeOfferType, orderIds: orderIds);
    } catch (e) {
      return _reportSendTradeOfferResponse(e,
          tradeOfferType: tradeOfferType, orderIds: orderIds);
    }
  }

  /// 向服务器报告发送报价的结果。抛出错误：
  /// 1. PackBool 此时表示服务器返回错误情况，可以显示msg
  /// 2. DioError 此时表示Http网络错误
  static Future<bool> _reportSendTradeOfferResponse(
    Object response, {
    required int tradeOfferType,
    required List<String> orderIds,
  }) async {
    String? r;
    if (response is String) {
      r = response;
    }
    if (response is DioError) {
      r = response.response.toString();
    }
    final reportResponse = await SteamUtils.reportTradeOfferResponse(
      r,
      tradeOfferType: tradeOfferType,
      orderIds: orderIds,
    );
    if (reportResponse.code == 0) {
      return true;
    }
    throw reportResponse;
  }
}
