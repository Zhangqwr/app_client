import 'package:cs2go_app/pages/login/model/login_data.dart';

/// 登陆事件
/// 发送：登陆成功后
class LoginEvent {
  final LoginData user;

  LoginEvent(this.user);
}
