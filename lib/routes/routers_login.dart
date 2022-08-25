import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/login/login.dart';
import 'package:cs2go_app/pages/login/login_by_password.dart';
import 'package:cs2go_app/pages/login/login_callback.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
登录有关页面的路由配置
 */
const loginRoutes = <AutoRoute>[
  AutoRoute(path: RouteName.login, page: Login),
  AutoRoute(path: RouteName.loginByPassword, page: LoginByPasswordPage),
  AutoRoute(path: RouteName.webLoginCallback, page: LoginCallbackPage)
];
