import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/pages/AppMain/AppMain.dart';
import 'package:app_client/pages/Login/Login.dart';
import 'package:app_client/pages/SplashPage/SplashPage.dart';
import 'package:app_client/pages/help/help_center.dart';
import 'package:app_client/pages/help/help_detail.dart';
import 'package:app_client/pages/myself/buy_log.dart';
import 'package:app_client/pages/myself/buy_offer.dart';
import 'package:app_client/pages/myself/buy_pay.dart';
import 'package:app_client/pages/myself/follow_class.dart';
import 'package:app_client/pages/myself/follow_market.dart';
import 'package:app_client/pages/myself/messages.dart';
import 'package:app_client/pages/myself/myself.dart';
import 'package:app_client/pages/myself/sell_ing.dart';
import 'package:app_client/pages/myself/sell_log.dart';
import 'package:app_client/pages/myself/sell_sending.dart';
import 'package:app_client/pages/myself/sells.dart';
import 'package:app_client/pages/myself/wallet.dart';
import 'package:app_client/pages/myself/wallet_charge_log.dart';
import 'package:app_client/pages/myself/want_launch.dart';
import 'package:app_client/pages/myself/want_log.dart';
import 'package:app_client/pages/myself/want_recv.dart';
import 'package:app_client/pages/myself/wanting.dart';
import 'package:app_client/pages/settings/about.dart';
import 'package:app_client/pages/settings/api_key.dart';
import 'package:app_client/pages/settings/identification.dart';
import 'package:app_client/pages/settings/msg_setting.dart';
import 'package:app_client/pages/settings/safe_setting.dart';
import 'package:app_client/pages/settings/seller.dart';
import 'package:app_client/pages/settings/steam_setting.dart';
import 'package:app_client/pages/settings/system_setting.dart';
import 'package:app_client/pages/settings/trade_url.dart';
import 'package:app_client/pages/settings/wechat.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/routes/routers.gr.dart';
import 'package:app_client/widgets/webview_page.dart';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:openapi/openapi.dart';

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
    AutoRoute(path: RouteName.helpCenter, page: HelpCenter),
    AutoRoute(path: RouteName.helpDetail, page: HelpDetail),
    AutoRoute(path: RouteName.myself, guards: [AuthGuard], page: Myself),
    AutoRoute(path: RouteName.myWallet, guards: [AuthGuard], page: WalletPage),
    AutoRoute(
        path: RouteName.chargeLog,
        guards: [AuthGuard],
        page: WalletChargeLogPage),
    AutoRoute(
        path: RouteName.followMarket,
        guards: [AuthGuard],
        page: FollowMarketPage),
    AutoRoute(
        path: RouteName.followClass,
        guards: [AuthGuard],
        page: FollowClassPage),
    AutoRoute(
        path: RouteName.myMessages, guards: [AuthGuard], page: MessagesPage),
    AutoRoute(path: RouteName.myBuyPay, guards: [AuthGuard], page: BuyPayPage),
    AutoRoute(
        path: RouteName.myBuyOffer, guards: [AuthGuard], page: BuyOfferPage),
    AutoRoute(path: RouteName.myBuyLog, guards: [AuthGuard], page: BuyLogPage),
    AutoRoute(path: RouteName.mySells, guards: [AuthGuard], page: SellsPage),
    AutoRoute(
        path: RouteName.mySellSending,
        guards: [AuthGuard],
        page: SellSendingPage),
    AutoRoute(
        path: RouteName.mySelling, guards: [AuthGuard], page: SellingPage),
    AutoRoute(
        path: RouteName.mySellLog, guards: [AuthGuard], page: SellLogPage),
    AutoRoute(
        path: RouteName.myWantRecv, guards: [AuthGuard], page: WantRecvPage),
    AutoRoute(
        path: RouteName.myWanting, guards: [AuthGuard], page: WantingPage),
    AutoRoute(
        path: RouteName.myWantLaunch,
        guards: [AuthGuard],
        page: WantLaunchPage),
    AutoRoute(
        path: RouteName.myWantLog, guards: [AuthGuard], page: WantLogPage),
    AutoRoute(
        path: RouteName.identification,
        guards: [AuthGuard],
        page: IdentificationPage),
    AutoRoute(
        path: RouteName.steamSettings,
        guards: [AuthGuard],
        page: SteamSettingPage),
    AutoRoute(
        path: RouteName.steamTradeURL, guards: [AuthGuard], page: TradeURLPage),
    AutoRoute(
        path: RouteName.steamAPIKey, guards: [AuthGuard], page: ApiKeyPage),
    AutoRoute(
        path: RouteName.mySettings,
        guards: [AuthGuard],
        page: SystemSettingPage),
    AutoRoute(
        path: RouteName.msgSetting, guards: [AuthGuard], page: MsgSettingPage),
    AutoRoute(path: RouteName.safe, guards: [AuthGuard], page: SafePage),
    AutoRoute(path: RouteName.wechat, guards: [AuthGuard], page: WechatPage),
    AutoRoute(path: RouteName.seller, guards: [AuthGuard], page: SellerPage),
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
    // 需要登陆的路由，但没有登陆信息。需要记录当前页面路由，在登陆成功后恢复，并切换到目标
    final rootRouter = router.root;
    final topRoute = router.topRoute;
    final loginRoute = LoginRoute(onResult: ({Account? user}) {
      if (user != null) {
        rootRouter.popUntilRouteWithName(topRoute.name);
        resolver.next();
      }
    });
    rootRouter.push(loginRoute);
  }
}
