import 'package:flutter/cupertino.dart';
import 'package:app_client/api/openapi.swagger.dart';
import 'package:sp_util/sp_util.dart';

class UserModel extends ChangeNotifier {
  static const String profile = 'profile';
  static const String tempProfile = 'temp_profile';

  Account? _user;
  Account? _temp_user;

  Account? get user => _user;
  Account? get temp_user => _temp_user;

  bool get hasUser {
    _user = SpUtil.getObj(
        profile, (v) => Account.fromJson(v as Map<String, dynamic>));
    // Log.e(" getobj : $_user");
    return _user != null;
  }

  UserModel() {
    _user = SpUtil.getObj(
        profile, (v) => Account.fromJson(v as Map<String, dynamic>));
    _temp_user = SpUtil.getObj(
        tempProfile, (v) => Account.fromJson(v as Map<String, dynamic>));
  }

  saveUser(Account user) {
    _user = user;
    notifyListeners();
    SpUtil.putObject(profile, user);
  }

  saveTempUser(Account user) {
    _temp_user = user;
    notifyListeners();
    SpUtil.putObject(tempProfile, user);
  }

  static String currentUser() {
    Account? _user = SpUtil.getObj(
        profile, (v) => Account.fromJson(v as Map<String, dynamic>));
    if (_user != null) {
      return _user.email ?? '';
    }
    return '';
  }

  static bool login() {
    Account? _user = SpUtil.getObj(
        profile, (v) => Account.fromJson(v as Map<String, dynamic>));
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
}
