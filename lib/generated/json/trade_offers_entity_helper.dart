import 'package:guard/models/trade_offers_entity.dart';

tradeOffersEntityFromJson(TradeOffersEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['data'] != null) {
    data.data = (json['data'] as List)
        .map((v) => TradeOffersData().fromJson(v))
        .toList();
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  if (json['total'] != null) {
    data.total = json['total'] is String
        ? int.tryParse(json['total'])
        : json['total'].toInt();
  }
  return data;
}

Map<String, dynamic> tradeOffersEntityToJson(TradeOffersEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['data'] = entity.data?.map((v) => v.toJson()).toList();
  data['msg'] = entity.msg;
  data['total'] = entity.total;
  return data;
}

tradeOffersDataFromJson(TradeOffersData data, Map<String, dynamic> json) {
  if (json['callbackUrl'] != null) {
    data.callbackUrl = json['callbackUrl'].toString();
  }
  if (json['createTime'] != null) {
    data.createTime = json['createTime'].toString();
  }
  if (json['currency'] != null) {
    data.currency = json['currency'].toString();
  }
  if (json['expireTime'] != null) {
    data.expireTime = json['expireTime'].toString();
  }
  if (json['generateAssets'] != null) {
    data.generateAssets = json['generateAssets'].toString();
  }
  if (json['modifyTime'] != null) {
    data.modifyTime = json['modifyTime'].toString();
  }
  if (json['offerId'] != null) {
    data.offerId = json['offerId'].toString();
  }
  if (json['receiverAmount'] != null) {
    data.receiverAmount = json['receiverAmount'] is String
        ? int.tryParse(json['receiverAmount'])
        : json['receiverAmount'].toInt();
  }
  if (json['receiverAvatar'] != null) {
    data.receiverAvatar = json['receiverAvatar'].toString();
  }
  if (json['receiverCount'] != null) {
    data.receiverCount = json['receiverCount'] is String
        ? int.tryParse(json['receiverCount'])
        : json['receiverCount'].toInt();
  }
  if (json['receiverItemIds'] != null) {
    data.receiverItemIds = json['receiverItemIds'].toString();
  }
  if (json['receiverItems'] != null) {
    data.receiverItems = (json['receiverItems'] as List)
        .map((v) => TradeOffersDataItem().fromJson(v))
        .toList();
  }
  if (json['receiverName'] != null) {
    data.receiverName = json['receiverName'].toString();
  }
  if (json['receiverOpenId'] != null) {
    data.receiverOpenId = json['receiverOpenId'].toString();
  }
  if (json['receiverProducts'] != null) {
    data.receiverProducts = json['receiverProducts'].toString();
  }
  if (json['receiverProductsUrl'] != null) {
    data.receiverProductsUrl = json['receiverProductsUrl'].toString();
  }
  if (json['remark'] != null) {
    data.remark = json['remark'].toString();
  }
  if (json['senderAmount'] != null) {
    data.senderAmount = json['senderAmount'] is String
        ? int.tryParse(json['senderAmount'])
        : json['senderAmount'].toInt();
  }
  if (json['senderAvatar'] != null) {
    data.senderAvatar = json['senderAvatar'].toString();
  }
  if (json['senderCount'] != null) {
    data.senderCount = json['senderCount'] is String
        ? int.tryParse(json['senderCount'])
        : json['senderCount'].toInt();
  }
  if (json['senderItemIds'] != null) {
    data.senderItemIds = json['senderItemIds'].toString();
  }
  if (json['senderItems'] != null) {
    data.senderItems = (json['senderItems'] as List)
        .map((v) => TradeOffersDataItem().fromJson(v))
        .toList();
  }
  if (json['senderName'] != null) {
    data.senderName = json['senderName'].toString();
  }
  if (json['senderOpenId'] != null) {
    data.senderOpenId = json['senderOpenId'].toString();
  }
  if (json['senderProducts'] != null) {
    data.senderProducts = json['senderProducts'].toString();
  }
  if (json['senderProductsUrl'] != null) {
    data.senderProductsUrl = json['senderProductsUrl'].toString();
  }
  if (json['state'] != null) {
    data.state = json['state'] is String
        ? int.tryParse(json['state'])
        : json['state'].toInt();
  }
  return data;
}

Map<String, dynamic> tradeOffersDataToJson(TradeOffersData entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['callbackUrl'] = entity.callbackUrl;
  data['createTime'] = entity.createTime;
  data['currency'] = entity.currency;
  data['expireTime'] = entity.expireTime;
  data['generateAssets'] = entity.generateAssets;
  data['modifyTime'] = entity.modifyTime;
  data['offerId'] = entity.offerId;
  data['receiverAmount'] = entity.receiverAmount;
  data['receiverAvatar'] = entity.receiverAvatar;
  data['receiverCount'] = entity.receiverCount;
  data['receiverItemIds'] = entity.receiverItemIds;
  data['receiverItems'] = entity.receiverItems?.map((v) => v.toJson()).toList();
  data['receiverName'] = entity.receiverName;
  data['receiverOpenId'] = entity.receiverOpenId;
  data['receiverProducts'] = entity.receiverProducts;
  data['receiverProductsUrl'] = entity.receiverProductsUrl;
  data['remark'] = entity.remark;
  data['senderAmount'] = entity.senderAmount;
  data['senderAvatar'] = entity.senderAvatar;
  data['senderCount'] = entity.senderCount;
  data['senderItemIds'] = entity.senderItemIds;
  data['senderItems'] = entity.senderItems?.map((v) => v.toJson()).toList();
  data['senderName'] = entity.senderName;
  data['senderOpenId'] = entity.senderOpenId;
  data['senderProducts'] = entity.senderProducts;
  data['senderProductsUrl'] = entity.senderProductsUrl;
  data['state'] = entity.state;
  return data;
}

tradeOffersDataItemFromJson(
    TradeOffersDataItem data, Map<String, dynamic> json) {
  if (json['appId'] != null) {
    data.appId = json['appId'] is String
        ? int.tryParse(json['appId'])
        : json['appId'].toInt();
  }
  if (json['category'] != null) {
    data.category = json['category'] is String
        ? int.tryParse(json['category'])
        : json['category'].toInt();
  }
  if (json['currency'] != null) {
    data.currency = json['currency'].toString();
  }
  if (json['iconUrl'] != null) {
    data.iconUrl = json['iconUrl'].toString();
  }
  if (json['marketHashName'] != null) {
    data.marketHashName = json['marketHashName'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['priceSteam'] != null) {
    data.priceSteam = json['priceSteam'] is String
        ? int.tryParse(json['priceSteam'])
        : json['priceSteam'].toInt();
  }
  if (json['quality'] != null) {
    data.quality = json['quality'].toString();
  }
  if (json['rarity'] != null) {
    data.rarity = json['rarity'].toString();
  }
  return data;
}

Map<String, dynamic> tradeOffersDataItemToJson(TradeOffersDataItem entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['appId'] = entity.appId;
  data['category'] = entity.category;
  data['currency'] = entity.currency;
  data['iconUrl'] = entity.iconUrl;
  data['marketHashName'] = entity.marketHashName;
  data['name'] = entity.name;
  data['priceSteam'] = entity.priceSteam;
  data['quality'] = entity.quality;
  data['rarity'] = entity.rarity;
  return data;
}
