import 'package:guard/models/account_entity.dart';

accountEntityFromJson(AccountEntity data, Map<String, dynamic> json) {
	if (json['code'] != null) {
		data.code = json['code'] is String
				? int.tryParse(json['code'])
				: json['code'].toInt();
	}
	if (json['msg'] != null) {
		data.msg = json['msg'].toString();
	}
	if (json['data'] != null) {
		data.data = AccountData().fromJson(json['data']);
	}
	return data;
}

Map<String, dynamic> accountEntityToJson(AccountEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['code'] = entity.code;
	data['msg'] = entity.msg;
	data['data'] = entity.data?.toJson();
	return data;
}

accountDataFromJson(AccountData data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'] is String
				? int.tryParse(json['id'])
				: json['id'].toInt();
	}
	if (json['email'] != null) {
		data.email = json['email'].toString();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['steam_id'] != null) {
		data.steamId = json['steam_id'];
	}
	if (json['avatar_url'] != null) {
		data.avatarUrl = json['avatar_url'];
	}
	if (json['nick_name'] != null) {
		data.nickName = json['nick_name'].toString();
	}
	if (json['phone_number'] != null) {
		data.phoneNumber = json['phone_number'].toString();
	}
	if (json['steam_trade_url'] != null) {
		data.steamTradeUrl = json['steam_trade_url'];
	}
	if (json['steam_api_key'] != null) {
		data.steamApiKey = json['steam_api_key'];
	}
	if (json['create_time'] != null) {
		data.createTime = json['create_time'].toString();
	}
	if (json['modify_time'] != null) {
		data.modifyTime = json['modify_time'].toString();
	}
	if (json['real_name_verification'] != null) {
		data.realNameVerification = json['real_name_verification'];
	}
	return data;
}

Map<String, dynamic> accountDataToJson(AccountData entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['email'] = entity.email;
	data['name'] = entity.name;
	data['steam_id'] = entity.steamId;
	data['avatar_url'] = entity.avatarUrl;
	data['nick_name'] = entity.nickName;
	data['phone_number'] = entity.phoneNumber;
	data['steam_trade_url'] = entity.steamTradeUrl;
	data['steam_api_key'] = entity.steamApiKey;
	data['create_time'] = entity.createTime;
	data['modify_time'] = entity.modifyTime;
	data['real_name_verification'] = entity.realNameVerification;
	return data;
}