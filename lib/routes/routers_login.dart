import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/Login/login.dart';
import 'package:cs2go_app/pages/Login/login_by_password.dart';
import 'package:cs2go_app/routes/routeName.dart';

/*
登录有关页面的路由配置
 */
const loginRoutes = <AutoRoute>[
  AutoRoute(path: RouteName.login, page: Login),
  AutoRoute(path: RouteName.loginByPassword, page: LoginByPasswordPage)
];
