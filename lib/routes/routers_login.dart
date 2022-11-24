import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/login/login.dart';
import 'package:cs2go_app/pages/login/login_by_password.dart';

abstract class LoginRouteNames {
  /// 登录页
  static const String login = '/login';

  ///密码登录
  static const String loginByPassword = '/loginByPassword';
}

/*
登录有关页面的路由配置
 */
const loginRoutes = <AutoRoute>[
  AutoRoute(path: LoginRouteNames.login, page: Login),
  AutoRoute(path: LoginRouteNames.loginByPassword, page: LoginByPasswordPage)
];
