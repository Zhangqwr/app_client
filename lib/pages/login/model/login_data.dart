import 'package:openapi/openapi.dart';

/// 登陆过程中的数据
class LoginData {
  Account account;
  AccountRegedit? regedit;
  LoginData({
    required this.account,
    this.regedit,
  });
}
