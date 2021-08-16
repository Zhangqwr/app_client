import 'package:guard/generated/json/base/json_convert_content.dart';
import 'package:guard/models/trade_offers_entity.dart';

class TradeInfoEntity with JsonConvert<TradeInfoEntity> {
  int code = 0;
  TradeInfoData? data;
  String msg = "";
}

class TradeInfoData with JsonConvert<TradeInfoData> {
  String? createTime;
  String? objOpenId;
  int? id;
  String? nickName;
  String? avatarUrl;
  int? rank;
  int? tradeCount;
}
