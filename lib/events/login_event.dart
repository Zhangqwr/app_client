import 'package:openapi/openapi.dart';

/// 登陆事件
/// 发送：登陆成功后
class LoginEvent {
  final Account user;

  LoginEvent(this.user);
}
