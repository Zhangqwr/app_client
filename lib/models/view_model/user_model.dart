import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';

class UserModel extends ChangeNotifier {
  static const String profile = 'profile';

  Account? _user;

  Account? get user => _user;

  bool get hasUser {
    _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
    return _user != null;
  }

  String get showName {
    if (login()) {
      return _user!.nickname;
    } else {
      return "未登录";
    }
  }

  String get showPhone {
    if (login()) {
      // 4~7位显示为*
      // return _user!.phoneNumber.replaceFirst(new RegExp(r'\d{4}'), '****', 3);
      return '不用手机号';
    } else {
      return "未登录";
    }
  }

  String get showIdCard {
    if (login()) {
      if(_user!.verifyState==1){
        // 5~10位显示为*
        return _user!.idCardExport;
      }else{
        return "未认证";
      }
    } else {
      return "未登录";
    }
  }

  String get avatar {
    if (login()) {
      return _user!.avatarUrl ?? "";
    } else {
      return "";
    }
  }

  ImageProvider get showAvatar {
    if (login()) {
      return NetworkImage(avatar);
    }
    return AssetImage(Assets.images.home.headPic.path);
  }

  ImageProvider get showSteamAvatar {
    if (login() && user?.steamAvatarUrl != null) {
      return NetworkImage(user!.steamAvatarUrl!);
    }
    return AssetImage(Assets.images.home.headPic.path);
  }

  /// 账户总额 = 可提现余额+不可提现余额+冻结余额
  String get allBalance {
    if (login()) {
      var ret =
          _user!.balance! + _user!.cashBalance! + _user!.freezeBalance!;
      return ret.toString();
    } else {
      return "0";
    }
  }

  /// 可提现余额
  String get balance {
    if (login()) {
      return _user!.balance!.toString();
    }
    return "0";
  }

  /// 不可提现余额
  String get cashBalance {
    if (login()) {
      return _user!.cashBalance!.toString();
    }
    return "0";
  }

  /// 冻结余额
  String get freezeBalance {
    if (login()) {
      return _user!.freezeBalance!.toString();
    }
    return "0";
  }

  UserModel() {
    _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
  }

  saveUser(Account user) {
    _user = user;
    SpUtil.putString(
        profile, standardSerializers.toJson(Account.serializer, _user));
    notifyListeners();
  }

  // static String currentUser() {
  //   Account? _user = SpUtil.getObj2(
  //       profile, (v) => standardSerializers.deserializeWith(Account.serializer, v) );
  //   if (_user != null) {
  //     return _user.email ?? '';
  //   }
  //   return '';
  // }

  // 渲染中使用
  bool login() {
    return _user != null;
  }

// 渲染中使用
  bool isMe(int? accountId) {
    return _user != null && _user!.id == accountId;
  }

  // 一般逻辑中使用
  static bool isLogin() {
    Account? _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
    _user = _user;
    return _user != null;
  }


  void refreshUserInfo() async {
    final instance = getOpenapi().getMeApi();
    var user = await instance.me();
    if (user.data != null && user.data!.code == 0) {
      saveUser(user.data!.data!);
    }else{
      clearUser();
    }
  }

  void reload() async {
    _user = SpUtil.getObj2(
        profile, (v) => standardSerializers.fromJson(Account.serializer, v));
  }

  void logout() async {
    final instance = getOpenapi().getLoginApi();
    var user = await instance.logout();
    if (user.data != null && user.data!.code == 0) {
      clearUser();
    }
  }

  /// 清除持久化的用户数据
  clearUser() {
    _user = null;
    SpUtil.remove(profile);

    notifyListeners();
  }
}
