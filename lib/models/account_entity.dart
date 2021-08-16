import 'package:guard/generated/json/base/json_convert_content.dart';

class AccountEntity with JsonConvert<AccountEntity> {
  late int code;
  AccountData? data;
  late String msg;
}

class AccountData with JsonConvert<AccountData> {
  String? alipayAccount;
  String? alipayName;
  String? avatarUrl;
  double balance = 0.0;
  double balanceCash = 0.0;
  bool? bindQq;
  bool? bindSteam;
  bool? bindWx;
  String? createTime;
  String? email;
  String? empiric;
  int flag = 0;
  bool? hasTradepassword;
  int id = 0;
  String? idCard;
  int? merchantId;
  String? modifyTime;
  String? nickName;
  String? openId;
  String? phoneNumber;
  String? platform;
  String? qqNickName;
  int? rank;
  String? remark;
  int? socialUserId;
  int? status;
  String? steamApiKey;
  String? steamId;
  String? steamNickName;
  String? steamTradeUrl;
  String? tradeUrl;
  String? wxNickName;
  String? deviceUUID;
  bool guard=false;

  String getBalance() {
    double total = balance + balanceCash;
    return total.toString();
  }
}
