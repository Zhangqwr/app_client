import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/pages/AppMain/AppMain.dart';
import 'package:app_client/pages/AppMain/account/about.dart';
import 'package:app_client/pages/AppMain/account/account.dart';
import 'package:app_client/pages/AppMain/account/info.dart';
import 'package:app_client/pages/AppMain/account/system_setting.dart';
import 'package:app_client/pages/AppMain/account/trade_setting.dart';
import 'package:app_client/pages/AppMain/account/trade_url.dart';
import 'package:app_client/pages/Login/Login.dart';
import 'package:app_client/pages/SplashPage/SplashPage.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/webview_page.dart';

// 添加新的路由之后，执行以下命令生成路由代码
// flutter packages pub run build_runner build
@MaterialAutoRouter(
  routes: <AutoRoute>[
    AutoRoute(path: RouteName.appMain, page: AppMain, initial: true),
    // AutoRoute(path: RouteName.home, page: AppMain),
    AutoRoute(path: RouteName.webViewPage, page: WebViewPage),
    AutoRoute(path: RouteName.login, page: Login),
    AutoRoute(path: RouteName.splashPage, page: SplashPage),
    AutoRoute(path: RouteName.about, page: AboutPage),
    AutoRoute(path: RouteName.myself, guards: [AuthGuard], page: AccountPage),
    AutoRoute(
        path: RouteName.infomation, guards: [AuthGuard], page: AccountInfo),
    AutoRoute(
        path: RouteName.tradeUrlSettings, guards: [AuthGuard], page: TradeUrl),
    AutoRoute(
        path: RouteName.settings, guards: [AuthGuard], page: SystemSetting),
    AutoRoute(
        path: RouteName.tradeSettings, guards: [AuthGuard], page: TradeSetting)
  ],
)
class $AppRouter {}

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (UserModel.login()) {
      resolver.next(true);
      return;
    }

    router.root.pushNamed(RouteName.login);
  }
}
