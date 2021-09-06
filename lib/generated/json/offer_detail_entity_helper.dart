import 'package:guard/models/offer_detail_entity.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/models/trade_offers_entity.dart';

offerDetailEntityFromJson(OfferDetailEntity data, Map<String, dynamic> json) {
	if (json['code'] != null) {
		data.code = json['code'] is String
				? int.tryParse(json['code'])
				: json['code'].toInt();
	}
	if (json['data'] != null) {
		data.data = OfferDetailData().fromJson(json['data']);
	}
	if (json['msg'] != null) {
		data.msg = json['msg'].toString();
	}
	return data;
}

Map<String, dynamic> offerDetailEntityToJson(OfferDetailEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['code'] = entity.code;
	data['data'] = entity.data?.toJson();
	data['msg'] = entity.msg;
	return data;
}

offerDetailDataFromJson(OfferDetailData data, Map<String, dynamic> json) {
	if (json['createTime'] != null) {
		data.createTime = json['createTime'].toString();
	}
	if (json['expireTime'] != null) {
		data.expireTime = json['expireTime'].toString();
	}
	if (json['generateAssets'] != null) {
		data.generateAssets = json['generateAssets'].toString();
	}
	if (json['id'] != null) {
		data.id = json['id'] is String
				? int.tryParse(json['id'])
				: json['id'].toInt();
	}
	if (json['modifyTime'] != null) {
		data.modifyTime = json['modifyTime'].toString();
	}
	if (json['offerId'] != null) {
		data.offerId = json['offerId'].toString();
	}
	if (json['receiverAvatar'] != null) {
		data.receiverAvatar = json['receiverAvatar'].toString();
	}
	if (json['receiverId'] != null) {
		data.receiverId = json['receiverId'].toString();
	}
	if (json['receiverItemIds'] != null) {
		data.receiverItemIds = json['receiverItemIds'].toString();
	}
	if (json['receiverItems'] != null) {
		data.receiverItems = (json['receiverItems'] as List).map((v) => TradeOffersDataItem().fromJson(v)).toList();
	}
	if (json['receiverName'] != null) {
		data.receiverName = json['receiverName'].toString();
	}
	if (json['receiverOpenId'] != null) {
		data.receiverOpenId = json['receiverOpenId'].toString();
	}
	if (json['remark'] != null) {
		data.remark = json['remark'].toString();
	}
	if (json['senderAvatar'] != null) {
		data.senderAvatar = json['senderAvatar'].toString();
	}
	if (json['senderId'] != null) {
		data.senderId = json['senderId'].toString();
	}
	if (json['senderItemIds'] != null) {
		data.senderItemIds = json['senderItemIds'].toString();
	}
	if (json['senderItems'] != null) {
		data.senderItems = (json['senderItems'] as List).map((v) => TradeOffersDataItem().fromJson(v)).toList();
	}
	if (json['senderName'] != null) {
		data.senderName = json['senderName'].toString();
	}
	if (json['senderOpenId'] != null) {
		data.senderOpenId = json['senderOpenId'].toString();
	}
	if (json['state'] != null) {
		data.state = json['state'] is String
				? int.tryParse(json['state'])
				: json['state'].toInt();
	}
	if (json['direction'] != null) {
		data.direction = json['direction'] is String
				? int.tryParse(json['direction'])
				: json['direction'].toInt();
	}
	if (json['tradeInfoData'] != null) {
		data.tradeInfoData = TradeInfoData().fromJson(json['tradeInfoData']);
	}
	return data;
}

Map<String, dynamic> offerDetailDataToJson(OfferDetailData entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['createTime'] = entity.createTime;
	data['expireTime'] = entity.expireTime;
	data['generateAssets'] = entity.generateAssets;
	data['id'] = entity.id;
	data['modifyTime'] = entity.modifyTime;
	data['offerId'] = entity.offerId;
	data['receiverAvatar'] = entity.receiverAvatar;
	data['receiverId'] = entity.receiverId;
	data['receiverItemIds'] = entity.receiverItemIds;
	data['receiverItems'] =  entity.receiverItems?.map((v) => v.toJson())?.toList();
	data['receiverName'] = entity.receiverName;
	data['receiverOpenId'] = entity.receiverOpenId;
	data['remark'] = entity.remark;
	data['senderAvatar'] = entity.senderAvatar;
	data['senderId'] = entity.senderId;
	data['senderItemIds'] = entity.senderItemIds;
	data['senderItems'] =  entity.senderItems?.map((v) => v.toJson())?.toList();
	data['senderName'] = entity.senderName;
	data['senderOpenId'] = entity.senderOpenId;
	data['state'] = entity.state;
	data['direction'] = entity.direction;
	data['tradeInfoData'] = entity.tradeInfoData?.toJson();
	return data;
}