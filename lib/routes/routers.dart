import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/AppMain/AppMain.dart';
import 'package:cs2go_app/pages/Login/login.dart';
import 'package:cs2go_app/pages/Login/login_by_password.dart';
import 'package:cs2go_app/pages/Login/password_setting.dart';
import 'package:cs2go_app/pages/Login/verify_code.dart';
import 'package:cs2go_app/pages/SplashPage/SplashPage.dart';
import 'package:cs2go_app/pages/demo/demo_custom_tab_bar.dart';
import 'package:cs2go_app/pages/demo/demo_netimage.dart';
import 'package:cs2go_app/pages/demo/demo_search_enter_page.dart';
import 'package:cs2go_app/pages/demo/demo_search_keyword_page.dart';
import 'package:cs2go_app/pages/demo/demo_tab_app_bar_page.dart';
import 'package:cs2go_app/pages/jewelryDetails/jewelryDetails.dart';
import 'package:cs2go_app/pages/help/help_center.dart';
import 'package:cs2go_app/pages/help/help_detail.dart';
import 'package:cs2go_app/pages/market/type_detail_page.dart';
import 'package:cs2go_app/pages/myself/buy_log.dart';
import 'package:cs2go_app/pages/myself/buy_offer.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/messages.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/pages/myself/sell_ing.dart';
import 'package:cs2go_app/pages/myself/sell_log.dart';
import 'package:cs2go_app/pages/myself/sell_sending.dart';
import 'package:cs2go_app/pages/myself/sells.dart';
import 'package:cs2go_app/pages/myself/wallet.dart';
import 'package:cs2go_app/pages/myself/wallet_charge_log.dart';
import 'package:cs2go_app/pages/myself/want_launch.dart';
import 'package:cs2go_app/pages/myself/want_log.dart';
import 'package:cs2go_app/pages/myself/want_recv.dart';
import 'package:cs2go_app/pages/myself/want_tabs.dart';
import 'package:cs2go_app/pages/myself/wanting.dart';
import 'package:cs2go_app/pages/orderby/index.dart';
import 'package:cs2go_app/pages/search/search_index_page.dart';
import 'package:cs2go_app/pages/settings/about.dart';
import 'package:cs2go_app/pages/settings/account_setting.dart';
import 'package:cs2go_app/pages/settings/api_key.dart';
import 'package:cs2go_app/pages/settings/identification.dart';
import 'package:cs2go_app/pages/settings/msg_setting.dart';
import 'package:cs2go_app/pages/settings/safe_setting.dart';
import 'package:cs2go_app/pages/settings/seller.dart';
import 'package:cs2go_app/pages/settings/steam_setting.dart';
import 'package:cs2go_app/pages/settings/store_setting.dart';
import 'package:cs2go_app/pages/settings/system_setting.dart';
import 'package:cs2go_app/pages/settings/trade_url.dart';
import 'package:cs2go_app/pages/settings/wechat.dart';
import 'package:cs2go_app/pages/stocks/confirm_price.dart';
import 'package:cs2go_app/pages/stocks/modify_price.dart';
import 'package:cs2go_app/pages/stocks/selling_stocks.dart';
import 'package:cs2go_app/pages/stocks/steam_to_sell.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/pages/stocks/wait_for_sending.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:openapi/openapi.dart';

// 添加新的路由之后，执行以下命令生成路由代码
// flutter pub run build_runner build --delete-conflicting-outputs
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
        path: RouteName.jewelryDetails,
        guards: [AuthGuard],
        page: JewelryDetails),
    AutoRoute(path: RouteName.orderby, guards: [AuthGuard], page: Drderby),
    AutoRoute(
        path: RouteName.chargeLog,
        guards: [AuthGuard],
        page: WalletChargeLogPage),
    AutoRoute(
        path: RouteName.collectionPage,
        guards: [AuthGuard],
        page: CollectionPage),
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
        path: RouteName.myWantTabs, guards: [AuthGuard], page: WantTabsPage),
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
        path: RouteName.storeSettings,
        guards: [AuthGuard],
        page: StoreSettingPage),
    AutoRoute(
        path: RouteName.mySettings,
        guards: [AuthGuard],
        page: SystemSettingPage),
    AutoRoute(
        path: RouteName.msgSetting, guards: [AuthGuard], page: MsgSettingPage),
    AutoRoute(path: RouteName.safe, guards: [AuthGuard], page: SafePage),
    AutoRoute(path: RouteName.wechat, guards: [AuthGuard], page: WechatPage),
    AutoRoute(path: RouteName.seller, guards: [AuthGuard], page: SellerPage),
    AutoRoute(path: RouteName.verifycode, page: VerifyCodePage),
    AutoRoute(path: RouteName.stocksSteam, page: SteamToSellPage),
    AutoRoute(path: RouteName.stocksConfirmPrice, page: ConfirmPricePage),
    AutoRoute(path: RouteName.stocksSelling, page: SellingStockPage),
    AutoRoute(path: RouteName.stocksTobeSending, page: WaitForSendingPage),
    AutoRoute(path: RouteName.stocksManager, page: StocksManagerPage),
    AutoRoute(path: RouteName.stocksModifyPrice, page: ModifyPricePage),
    AutoRoute(path: RouteName.passwordSetting, page: PasswordSettingPage),
    AutoRoute<String>(path: RouteName.searchIndexPage, page: SearchIndexPage),
    AutoRoute(path: RouteName.demoSearchEnter, page: DemoSearchEnterPage),
    AutoRoute(path: RouteName.demoSearchKeyword, page: DemoSearchKeyWordPage),
    AutoRoute(path: RouteName.demoCustomTabBar, page: DemoCustomTabBarPage),
    AutoRoute(path: RouteName.typeDetailPage, page: TypeDetailPage),
    AutoRoute(path: RouteName.demoAccessoryWidgets, page: AccessoryWidgetsPage),
    AutoRoute(path: RouteName.demoAppDialog, page: AppDialogDemoPage),
    AutoRoute(path: RouteName.demoTabAppBarPage, page: DemoTabAppBarPage),
    AutoRoute(path: RouteName.demoNetImagePage, page: DemoNetImagePage),
    AutoRoute(path: RouteName.accountSettings, page: AccountSettingPage),
    AutoRoute(path: RouteName.loginByPassword, page: LoginByPasswordPage)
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
