import 'package:guard/models/offer_detail_entity.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/models/trade_offers_entity.dart';

tradeInfoEntityFromJson(TradeInfoEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['data'] != null) {
    data.data = TradeInfoData().fromJson(json['data']);
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  return data;
}

Map<String, dynamic> tradeInfoEntityToJson(TradeInfoEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['data'] = entity.data?.toJson();
  data['msg'] = entity.msg;
  return data;
}

tradeInfoDataFromJson(TradeInfoData data, Map<String, dynamic> json) {
  if (json['createTime'] != null) {
    data.createTime = json['createTime'].toString();
  }

  if (json['objOpenId'] != null) {
    data.objOpenId = json['objOpenId'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['nickName'] != null) {
    data.nickName = json['nickName'].toString();
  }
  if (json['avatarUrl'] != null) {
    data.avatarUrl = json['avatarUrl'].toString();
  }

  if (json['rank'] != null) {
    data.rank = json['rank'] is String
        ? int.tryParse(json['rank'])
        : json['rank'].toInt();
  }

  if (json['tradeCount'] != null) {
    data.tradeCount = json['tradeCount'] is String
        ? int.tryParse(json['tradeCount'])
        : json['tradeCount'].toInt();
  }
  return data;
}

Map<String, dynamic> tradeInfoDataToJson(TradeInfoData entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['createTime'] = entity.createTime;
  data['objOpenId'] = entity.objOpenId;
  data['nickName'] = entity.nickName;
  data['id'] = entity.id;
  data['avatarUrl'] = entity.avatarUrl;
  data['rank'] = entity.rank;
  data['tradeCount'] = entity.tradeCount;
  return data;
}
