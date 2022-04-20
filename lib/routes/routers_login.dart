import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/login/login.dart';
import 'package:cs2go_app/pages/login/login_by_password.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';

/*
登录有关页面的路由配置
 */
const loginRoutes = <AutoRoute>[
  AutoRoute(
      path: RouteName.login, guards: [EventTrackerAutoGuard], page: Login),
  AutoRoute(
      path: RouteName.loginByPassword,
      guards: [EventTrackerAutoGuard],
      page: LoginByPasswordPage)
];
