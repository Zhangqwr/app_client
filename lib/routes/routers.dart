import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/pages/app_main/app_main.dart';
import 'package:cs2go_app/pages/help/help_center.dart';
import 'package:cs2go_app/pages/help/help_detail.dart';
import 'package:cs2go_app/pages/login/guide_one.dart';
import 'package:cs2go_app/pages/login/guide_two.dart';
import 'package:cs2go_app/pages/login/password_setting.dart';
import 'package:cs2go_app/pages/login/sign_up.dart';
import 'package:cs2go_app/pages/login/steam_info.dart';
import 'package:cs2go_app/pages/login/verify_code.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/messages.dart';
import 'package:cs2go_app/pages/myself/purchase_record/buy_log.dart';
import 'package:cs2go_app/pages/myself/wallet.dart';
import 'package:cs2go_app/pages/myself/wallet_charge_log.dart';
import 'package:cs2go_app/pages/myself/wallet_flow_log.dart';
import 'package:cs2go_app/pages/search/search_index_page.dart';
import 'package:cs2go_app/pages/settings/api_key.dart';
import 'package:cs2go_app/pages/settings/change_nickname.dart';
import 'package:cs2go_app/pages/settings/identification.dart';
import 'package:cs2go_app/pages/settings/msg_setting.dart';
import 'package:cs2go_app/pages/settings/safe_setting.dart';
import 'package:cs2go_app/pages/settings/trade_url.dart';
import 'package:cs2go_app/pages/splash/splash_page.dart';
import 'package:cs2go_app/pages/want/want_creation_page.dart';
import 'package:cs2go_app/pages/want/want_detail.dart';
import 'package:cs2go_app/pages/want/want_recv.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';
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
    AutoRoute(
        path: RouteName.appMain,
        guards: [EventTrackerAutoGuard],
        page: AppMain,
        initial: true),
    AutoRoute(
        path: RouteName.webViewPage,
        guards: [EventTrackerAutoGuard],
        page: WebViewPage),
    AutoRoute(
        path: RouteName.invisibleWebViewPage,
        guards: [EventTrackerAutoGuard],
        page: InvisibleWebViewPage),
    AutoRoute(
        path: RouteName.splashPage,
        guards: [EventTrackerAutoGuard],
        page: SplashPage),
    AutoRoute(
        path: RouteName.helpCenter,
        guards: [EventTrackerAutoGuard],
        page: HelpCenter),
    AutoRoute(
        path: RouteName.helpDetail,
        guards: [EventTrackerAutoGuard],
        page: HelpDetail),
    AutoRoute(
        path: RouteName.myWallet,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WalletPage),
    AutoRoute(
        path: RouteName.signup,
        guards: [EventTrackerAutoGuard],
        page: SignUpPage),
    AutoRoute(
        path: RouteName.guideOne,
        guards: [EventTrackerAutoGuard],
        page: GuideOnePage),
    AutoRoute(
        path: RouteName.guideTwo,
        guards: [EventTrackerAutoGuard],
        page: GuideTwoPage),
    AutoRoute(
        path: RouteName.steamInfo,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: SteamInfoPage),
    AutoRoute(
        path: RouteName.orderBy,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WantCreationPage),
    AutoRoute(
        path: RouteName.chargeLog,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WalletChargeLogPage),
    AutoRoute(
        path: RouteName.flowLog,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WalletFlowLogPage),
    AutoRoute(
        path: RouteName.collectionPage,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: CollectionPage),
    AutoRoute(
        path: RouteName.myMessages,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: MessagesPage),
    AutoRoute(
        path: RouteName.myBuyPay,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: BuyPayPage),
    AutoRoute(
        path: RouteName.myBuyLog,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: BuyLogPage),
    AutoRoute(
        path: RouteName.myWantTabs,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WantTabsPage),
    AutoRoute(
        path: RouteName.myWantReceive,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WantRecvPage),
    AutoRoute(
        path: RouteName.myWantDetail,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: WantDetail),
    AutoRoute(path: RouteName.identification, page: IdentificationPage),
    AutoRoute(
        path: RouteName.steamTradeURL,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: TradeURLPage),
    AutoRoute(
        path: RouteName.steamAPIKey,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: ApiKeyPage),
    AutoRoute(
        path: RouteName.msgSetting,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: MsgSettingPage),
    AutoRoute(
        path: RouteName.safe,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: SafePage),
    AutoRoute(
        path: RouteName.verifyCode,
        guards: [EventTrackerAutoGuard],
        page: VerifyCodePage),
    AutoRoute(
        path: RouteName.passwordSetting,
        guards: [EventTrackerAutoGuard],
        page: PasswordSettingPage),
    AutoRoute<String>(
        path: RouteName.searchIndexPage,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: SearchIndexPage),
    AutoRoute(
        path: RouteName.changeNickNamePage,
        guards: [AuthGuard, EventTrackerAutoGuard],
        page: ChangeNickNamePage),
    // AutoRoute(path: RouteName.webviewLink, guards: [EventTrackerAutoGuard], page: WebViewPage),
  ],
)
class $AppRouter {}
