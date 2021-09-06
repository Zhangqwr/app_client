import 'package:guard/generated/json/base/json_convert_content.dart';
import 'package:guard/generated/json/base/json_field.dart';

class AccountEntity with JsonConvert<AccountEntity> {
	int code = 0;
	String msg = "";
	AccountData? data;
}

class AccountData with JsonConvert<AccountData> {
	int? id;
	String? email;
	String? name;
	@JSONField(name: "steam_id")
	String? steamId;
	@JSONField(name: "avatar_url")
	String? avatarUrl;
	@JSONField(name: "nick_name")
	String? nickName;
	@JSONField(name: "phone_number")
	String? phoneNumber;
	@JSONField(name: "steam_trade_url")
	String? steamTradeUrl;
	@JSONField(name: "steam_api_key")
	String? steamApiKey;
	@JSONField(name: "create_time")
	String? createTime;
	@JSONField(name: "modify_time")
	String? modifyTime;
	@JSONField(name: "real_name_verification")
	bool? realNameVerification;
}
