import 'package:guard/models/account_entity.dart';

accountEntityFromJson(AccountEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['data'] != null) {
    data.data = AccountData().fromJson(json['data']);
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  return data;
}

Map<String, dynamic> accountEntityToJson(AccountEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['data'] = entity.data?.toJson();
  data['msg'] = entity.msg;
  return data;
}

accountDataFromJson(AccountData data, Map<String, dynamic> json) {
  if (json['alipayAccount'] != null) {
    data.alipayAccount = json['alipayAccount'].toString();
  }
  if (json['alipayName'] != null) {
    data.alipayName = json['alipayName'].toString();
  }
  if (json['avatarUrl'] != null) {
    data.avatarUrl = json['avatarUrl'].toString();
  }
  if (json['balance'] != null) {
    data.balance = json['balance'] is String
        ? double.tryParse(json['balance'])
        : json['balance'].toDouble();
  }
  if (json['balanceCash'] != null) {
    data.balanceCash = json['balanceCash'] is String
        ? double.tryParse(json['balanceCash'])
        : json['balanceCash'].toDouble();
  }
  if (json['bindQq'] != null) {
    data.bindQq = json['bindQq'];
  }
  if (json['bindSteam'] != null) {
    data.bindSteam = json['bindSteam'];
  }
  if (json['bindWx'] != null) {
    data.bindWx = json['bindWx'];
  }
  if (json['createTime'] != null) {
    data.createTime = json['createTime'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'].toString();
  }
  if (json['empiric'] != null) {
    data.empiric = json['empiric'].toString();
  }
  if (json['flag'] != null) {
    data.flag = json['flag'] is String
        ? int.tryParse(json['flag'])
        : json['flag'].toInt();
  }
  if (json['hasTradepassword'] != null) {
    data.hasTradepassword = json['hasTradepassword'];
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['idCard'] != null) {
    data.idCard = json['idCard'].toString();
  }
  if (json['merchantId'] != null) {
    data.merchantId = json['merchantId'] is String
        ? int.tryParse(json['merchantId'])
        : json['merchantId'].toInt();
  }
  if (json['modifyTime'] != null) {
    data.modifyTime = json['modifyTime'].toString();
  }
  if (json['nickName'] != null) {
    data.nickName = json['nickName'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['phoneNumber'] != null) {
    data.phoneNumber = json['phoneNumber'].toString();
  }
  if (json['platform'] != null) {
    data.platform = json['platform'].toString();
  }
  if (json['qqNickName'] != null) {
    data.qqNickName = json['qqNickName'].toString();
  }
  if (json['rank'] != null) {
    data.rank = json['rank'] is String
        ? int.tryParse(json['rank'])
        : json['rank'].toInt();
  }
  if (json['remark'] != null) {
    data.remark = json['remark'].toString();
  }
  if (json['socialUserId'] != null) {
    data.socialUserId = json['socialUserId'] is String
        ? int.tryParse(json['socialUserId'])
        : json['socialUserId'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['steamApiKey'] != null) {
    data.steamApiKey = json['steamApiKey'].toString();
  }
  if (json['steamId'] != null) {
    data.steamId = json['steamId'].toString();
  }
  if (json['steamNickName'] != null) {
    data.steamNickName = json['steamNickName'].toString();
  }
  if (json['steamTradeUrl'] != null) {
    data.steamTradeUrl = json['steamTradeUrl'].toString();
  }
  if (json['tradeUrl'] != null) {
    data.tradeUrl = json['tradeUrl'].toString();
  }
  if (json['wxNickName'] != null) {
    data.wxNickName = json['wxNickName'].toString();
  }
  if (json['guard'] != null) {
    data.guard = json['guard'];
  }
  if (json['deviceUUID'] != null) {
    data.deviceUUID = json['deviceUUID'].toString();
  }
  return data;
}

Map<String, dynamic> accountDataToJson(AccountData entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['alipayAccount'] = entity.alipayAccount;
  data['alipayName'] = entity.alipayName;
  data['avatarUrl'] = entity.avatarUrl;
  data['balance'] = entity.balance;
  data['balanceCash'] = entity.balanceCash;
  data['bindQq'] = entity.bindQq;
  data['bindSteam'] = entity.bindSteam;
  data['bindWx'] = entity.bindWx;
  data['createTime'] = entity.createTime;
  data['email'] = entity.email;
  data['empiric'] = entity.empiric;
  data['flag'] = entity.flag;
  data['hasTradepassword'] = entity.hasTradepassword;
  data['guard'] = entity.guard;
  data['id'] = entity.id;
  data['idCard'] = entity.idCard;
  data['merchantId'] = entity.merchantId;
  data['modifyTime'] = entity.modifyTime;
  data['nickName'] = entity.nickName;
  data['openId'] = entity.openId;
  data['phoneNumber'] = entity.phoneNumber;
  data['platform'] = entity.platform;
  data['qqNickName'] = entity.qqNickName;
  data['rank'] = entity.rank;
  data['remark'] = entity.remark;
  data['socialUserId'] = entity.socialUserId;
  data['status'] = entity.status;
  data['steamApiKey'] = entity.steamApiKey;
  data['steamId'] = entity.steamId;
  data['steamNickName'] = entity.steamNickName;
  data['steamTradeUrl'] = entity.steamTradeUrl;
  data['tradeUrl'] = entity.tradeUrl;
  data['wxNickName'] = entity.wxNickName;
  return data;
}
