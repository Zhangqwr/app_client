import 'package:openapi/openapi.dart';

/// 登陆过程中的数据
class LoginData {
  Account account;
  bool isNewUser;
  LoginData({
    required this.account,
    required this.isNewUser,
  });
}
