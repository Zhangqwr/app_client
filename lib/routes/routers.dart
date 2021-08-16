import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/pages/AppMain/AppMain.dart';
import 'package:guard/pages/AppMain/account/about.dart';
import 'package:guard/pages/AppMain/account/account.dart';
import 'package:guard/pages/AppMain/account/info.dart';
import 'package:guard/pages/AppMain/account/system_setting.dart';
import 'package:guard/pages/AppMain/account/trade_setting.dart';
import 'package:guard/pages/AppMain/account/trade_url.dart';
import 'package:guard/pages/AppMain/trade_offer/trade_offer_detail.dart';
import 'package:guard/pages/Login/AuthToken.dart';
import 'package:guard/pages/Login/Login.dart';
import 'package:guard/pages/SplashPage/SplashPage.dart';
import 'package:guard/routes/routeName.dart';
import 'package:guard/widgets/webview_page.dart';

// 添加新的路由之后，执行以下命令生成路由代码
// flutter packages pub run build_runner build
@MaterialAutoRouter(
  routes: <AutoRoute>[
    AutoRoute(path: RouteName.appMain, page: AppMain, initial: true),
    // AutoRoute(path: RouteName.home, page: AppMain),
    AutoRoute(path: RouteName.webViewPage, page: WebViewPage),
    AutoRoute(path: RouteName.login, page: Login),
    AutoRoute(path: RouteName.authToken, page: AuthToken),
    AutoRoute(path: RouteName.splashPage, page: SplashPage),
    AutoRoute(path: RouteName.about, page: AboutPage),
    AutoRoute(path: RouteName.myself, guards: [AuthGuard], page: AccountPage),
    AutoRoute(
        path: RouteName.tradeOffer,
        guards: [AuthGuard],
        page: TradeOfferDetail),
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
