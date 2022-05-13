import 'package:openapi/openapi.dart';

/// 登陆过程结束。用于在登陆页面及其子页面
class LoginProcessSuccessfulEvent {
  final Account user;

  LoginProcessSuccessfulEvent({required this.user});
}
