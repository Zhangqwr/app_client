import 'package:flutter/cupertino.dart';
import 'package:guard/models/account_entity.dart';
import 'package:sp_util/sp_util.dart';

class UserModel extends ChangeNotifier {
  static const String profile = 'profile';
  static const String tempProfile = 'temp_profile';

  AccountData? _user;
  AccountData? _temp_user;

  AccountData? get user => _user;
  AccountData? get temp_user => _temp_user;

  bool get hasUser {
    _user = SpUtil.getObj(
        profile, (v) => AccountData().fromJson(v as Map<String, dynamic>));
    // Log.e(" getobj : $_user");
    return _user != null;
  }

  UserModel() {
    _user = SpUtil.getObj(
        profile, (v) => AccountData().fromJson(v as Map<String, dynamic>));
    _temp_user = SpUtil.getObj(
        tempProfile, (v) => AccountData().fromJson(v as Map<String, dynamic>));
  }

  saveUser(AccountData user) {
    _user = user;
    notifyListeners();
    SpUtil.putObject(profile, user);
  }

  saveTempUser(AccountData user) {
    _temp_user = user;
    notifyListeners();
    SpUtil.putObject(tempProfile, user);
  }

  static String currentUser() {
    AccountData? _user = SpUtil.getObj(
        profile, (v) => AccountData().fromJson(v as Map<String, dynamic>));
    if (_user != null) {
      return _user.email ?? '';
    }
    return '';
  }

  static bool login() {
    AccountData? _user = SpUtil.getObj(
        profile, (v) => AccountData().fromJson(v as Map<String, dynamic>));
    return _user != null;
  }

  /// 清除持久化的用户数据
  clearUser() {
    _user = null;
    notifyListeners();
    SpUtil.remove(profile);
  }

  String nick() {
    return _user!.nickName ?? '';
  }

  String realname() {
    bool ret = _user!.idCard != null && _user!.idCard!.length > 10;
    if (ret) {
      return "已实名";
    }
    return "未实名";
  }
}
