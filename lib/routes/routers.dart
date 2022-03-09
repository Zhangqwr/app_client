import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/guide_one.dart';
import 'package:cs2go_app/pages/Login/guide_two.dart';
import 'package:cs2go_app/pages/Login/password_setting.dart';
import 'package:cs2go_app/pages/Login/sign_up.dart';
import 'package:cs2go_app/pages/Login/steam_info.dart';
import 'package:cs2go_app/pages/Login/verify_code.dart';
import 'package:cs2go_app/pages/SplashPage/SplashPage.dart';
import 'package:cs2go_app/pages/app_main/app_main.dart';
import 'package:cs2go_app/pages/help/help_center.dart';
import 'package:cs2go_app/pages/help/help_detail.dart';
import 'package:cs2go_app/pages/levelDetails/levelDetails.dart';
import 'package:cs2go_app/pages/levelDetails/secondaryDetails.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/messages.dart';
import 'package:cs2go_app/pages/myself/myself.dart';
import 'package:cs2go_app/pages/myself/purchase_record/buy_log.dart';
import 'package:cs2go_app/pages/myself/sale_record.dart';
import 'package:cs2go_app/pages/myself/sell_ing.dart';
import 'package:cs2go_app/pages/myself/sell_log.dart';
import 'package:cs2go_app/pages/myself/sell_sending.dart';
import 'package:cs2go_app/pages/myself/sells.dart';
import 'package:cs2go_app/pages/myself/wallet.dart';
import 'package:cs2go_app/pages/myself/wallet_charge_log.dart';
import 'package:cs2go_app/pages/myself/wallet_flow_log.dart';
import 'package:cs2go_app/pages/myself/wanting.dart';
import 'package:cs2go_app/pages/orderby/index.dart';
import 'package:cs2go_app/pages/search/search_index_page.dart';
import 'package:cs2go_app/pages/settings/api_key.dart';
import 'package:cs2go_app/pages/settings/change_nickname.dart';
import 'package:cs2go_app/pages/settings/identification.dart';
import 'package:cs2go_app/pages/settings/msg_setting.dart';
import 'package:cs2go_app/pages/settings/safe_setting.dart';
import 'package:cs2go_app/pages/settings/seller.dart';
import 'package:cs2go_app/pages/settings/steam_setting.dart';
import 'package:cs2go_app/pages/settings/store_setting.dart';
import 'package:cs2go_app/pages/settings/trade_url.dart';
import 'package:cs2go_app/pages/settings/wechat.dart';
import 'package:cs2go_app/pages/stocks/wait_for_sending.dart';
import 'package:cs2go_app/pages/want/want_detail.dart';
import 'package:cs2go_app/pages/want/want_launch.dart';
import 'package:cs2go_app/pages/want/want_log.dart';
import 'package:cs2go_app/pages/want/want_recv.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/routes/routers_demo.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/routes/routers_market.dart';
import 'package:cs2go_app/routes/routers_shop.dart';
import 'package:cs2go_app/routes/routers_stocks.dart';
import 'package:cs2go_app/routes/routes_order.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/routes/routes_tools.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:openapi/openapi.dart';

// 添加新的路由之后，执行以下命令生成路由代码
// flutter pub run build_runner build --delete-conflicting-outputs
// @CustomAutoRouter(
//   opaque: true,
@MaterialAutoRouter(
  routes: <AutoRoute>[
    ...marketRoutes, // 添加商城相关的路由
    ...demoRoutes, // 添加组件列表相关的路由
    ...loginRoutes, // 添加登录相关的路由
    ...toolsRoutes, // 工具相关的路由
    ...stocksRoutes, // 库存相关路由
    ...shopRoutes, // 店铺相关路由
    ...orderRoutes, // 订单相关路由
    ...settingsRoutes, // 设置相关路由界面
    AutoRoute(path: RouteName.appMain, page: AppMain, initial: true),
    AutoRoute(path: RouteName.webViewPage, page: WebViewPage),
    AutoRoute(path: RouteName.invisibleWebViewPage, page: InvisibleWebViewPage),
    AutoRoute(path: RouteName.splashPage, page: SplashPage),
    AutoRoute(path: RouteName.helpCenter, page: HelpCenter),
    AutoRoute(path: RouteName.helpDetail, page: HelpDetail),
    AutoRoute(path: RouteName.myself, guards: [AuthGuard], page: Myself),
    AutoRoute(path: RouteName.myWallet, guards: [AuthGuard], page: WalletPage),
    AutoRoute(path: RouteName.signup, page: SignUpPage),
    AutoRoute(path: RouteName.guideOne, page: GuideOnePage),
    AutoRoute(path: RouteName.guideTwo, page: GuideTwoPage),
    AutoRoute(
        path: RouteName.steamInfo, guards: [AuthGuard], page: SteamInfoPage),
    AutoRoute(
        path: RouteName.levelDetails, guards: [AuthGuard], page: LevelDetails),
    AutoRoute(
        path: RouteName.secondaryDetails,
        guards: [AuthGuard],
        page: SecondaryDetails),
    AutoRoute(path: RouteName.orderby, guards: [AuthGuard], page: Orderby),
    AutoRoute(
        path: RouteName.chargeLog,
        guards: [AuthGuard],
        page: WalletChargeLogPage),
    AutoRoute(
        path: RouteName.flowLog, guards: [AuthGuard], page: WalletFlowLogPage),
    AutoRoute(
        path: RouteName.collectionPage,
        guards: [AuthGuard],
        page: CollectionPage),
    AutoRoute(
        path: RouteName.myMessages, guards: [AuthGuard], page: MessagesPage),
    AutoRoute(path: RouteName.myBuyPay, guards: [AuthGuard], page: BuyPayPage),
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
        path: RouteName.saleRecord, guards: [AuthGuard], page: SaleRecord),
    AutoRoute(
        path: RouteName.myWantTabs, guards: [AuthGuard], page: WantTabsPage),
    AutoRoute(
        path: RouteName.myWantRecv, guards: [AuthGuard], page: WantRecvPage),
    AutoRoute(
        path: RouteName.myWanting, guards: [AuthGuard], page: WantingPage),
    AutoRoute(
        path: RouteName.myWantDetail, guards: [AuthGuard], page: WantDetail),
    AutoRoute(
        path: RouteName.myWantLaunch,
        guards: [AuthGuard],
        page: WantLaunchPage),
    AutoRoute(
        path: RouteName.myWantLog, guards: [AuthGuard], page: WantLogPage),
    AutoRoute(path: RouteName.identification, page: IdentificationPage),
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
        path: RouteName.msgSetting, guards: [AuthGuard], page: MsgSettingPage),
    AutoRoute(path: RouteName.safe, guards: [AuthGuard], page: SafePage),
    AutoRoute(path: RouteName.wechat, guards: [AuthGuard], page: WechatPage),
    AutoRoute(path: RouteName.seller, guards: [AuthGuard], page: SellerPage),
    AutoRoute(path: RouteName.verifycode, page: VerifyCodePage),
    AutoRoute(path: RouteName.stocksTobeSending, page: WaitForSendingPage),
    AutoRoute(path: RouteName.passwordSetting, page: PasswordSettingPage),
    AutoRoute<String>(path: RouteName.searchIndexPage, page: SearchIndexPage),
    AutoRoute(path: RouteName.changeNickNamePage, page: ChangeNickNamePage),
    // AutoRoute(path: RouteName.webviewLink, page: WebViewPage),
  ],
)
class $AppRouter {}

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (UserModel.isLogin()) {
      resolver.next(true);
      return;
    }
    // 需要登陆的路由，但没有登陆信息。需要记录当前页面路由，在登陆成功后恢复，并切换到目标
    final rootRouter = router.root;
    final topRoute = router.topRoute;
    final loginRoute = LoginRoute(onResult: ({Account? user}) {
      if (user != null) {
        rootRouter.popUntilRouteWithName(topRoute.name);
        Future.delayed(const Duration(milliseconds: 2), () {
          resolver.next(true);
        });
      }
    });
    rootRouter.push(loginRoute);
  }
}
