import 'package:cs2go_app/pages/login/model/login_data.dart';

/// 登陆过程结束。用于在登陆页面及其子页面
class LoginProcessSuccessfulEvent {
  final LoginData user;

  LoginProcessSuccessfulEvent({required this.user});
}
