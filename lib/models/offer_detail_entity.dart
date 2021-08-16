import 'package:guard/generated/json/base/json_convert_content.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/models/trade_offers_entity.dart';

class OfferDetailEntity with JsonConvert<OfferDetailEntity> {
  int code = 0;
  OfferDetailData? data;
  String msg = "";
}

class   OfferDetailData with JsonConvert<OfferDetailData> {
  String? createTime;
  String? expireTime;
  String? generateAssets;
  int? id;
  String? modifyTime;
  String? offerId;
  String? receiverAvatar;
  String? receiverId;
  String? receiverItemIds;
  List<TradeOffersDataItem>? receiverItems;
  String? receiverName;
  String? receiverOpenId;
  String? remark;
  String? senderAvatar;
  String? senderId;
  String? senderItemIds;
  List<TradeOffersDataItem>? senderItems;
  String? senderName;
  String? senderOpenId;
  int? state;
  int? direction;/// 1: sender 2: receiver
  /// 交易信息
  TradeInfoData? tradeInfoData;
}
