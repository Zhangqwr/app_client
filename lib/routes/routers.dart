import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/pages/app_main/root_tabs_page.dart';
import 'package:cs2go_app/pages/browser/browser_page.dart';
import 'package:cs2go_app/pages/browser/browser_test_page.dart';
import 'package:cs2go_app/pages/browser/invisible_paysolution_webview_page.dart';
import 'package:cs2go_app/pages/browser/invisible_steam_webview_page.dart';
import 'package:cs2go_app/pages/customer_service/customer_service_center.dart';
import 'package:cs2go_app/pages/login/guide_one.dart';
import 'package:cs2go_app/pages/login/guide_two.dart';
import 'package:cs2go_app/pages/login/password_setting.dart';
import 'package:cs2go_app/pages/login/sign_up.dart';
import 'package:cs2go_app/pages/login/steam_info.dart';
import 'package:cs2go_app/pages/login/verify_code.dart';
import 'package:cs2go_app/pages/myself/buy_pay.dart';
import 'package:cs2go_app/pages/myself/collection_page.dart';
import 'package:cs2go_app/pages/myself/merchant_statistics.dart';
import 'package:cs2go_app/pages/myself/messages.dart';
import 'package:cs2go_app/pages/search/search_index_page.dart';
import 'package:cs2go_app/pages/settings/api_key.dart';
import 'package:cs2go_app/pages/settings/change_nickname.dart';
import 'package:cs2go_app/pages/settings/identification.dart';
import 'package:cs2go_app/pages/settings/msg_setting.dart';
import 'package:cs2go_app/pages/settings/safe_setting.dart';
import 'package:cs2go_app/pages/settings/trade_url.dart';
import 'package:cs2go_app/pages/splash/splash_page.dart';
import 'package:cs2go_app/pages/want/want_accessory_picker_page.dart';
import 'package:cs2go_app/pages/want/want_creation_page.dart';
import 'package:cs2go_app/pages/want/want_detail.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers_demo.dart';
import 'package:cs2go_app/routes/routers_login.dart';
import 'package:cs2go_app/routes/routers_market.dart';
import 'package:cs2go_app/routes/routers_private.dart';
import 'package:cs2go_app/routes/routers_section.dart';
import 'package:cs2go_app/routes/routers_shop.dart';
import 'package:cs2go_app/routes/routers_stocks.dart';
import 'package:cs2go_app/routes/routes_browser.dart';
import 'package:cs2go_app/routes/routes_order.dart';
import 'package:cs2go_app/routes/routes_root.dart';
import 'package:cs2go_app/routes/routes_setting.dart';
import 'package:cs2go_app/routes/routes_steam.dart';
import 'package:cs2go_app/routes/routes_tools.dart';
import 'package:cs2go_app/routes/routes_wallet.dart';

import '../pages/browser/invisible_paysolution_true_money_webview_page.dart';
import '../pages/browser/steam_webview_page.dart';

// 添加新的路由之后，执行以下命令生成路由代码
// flutter pub run build_runner build --delete-conflicting-outputs
// @CustomAutoRouter(
//   opaque: true,
@MaterialAutoRouter(
  routes: <AutoRoute>[
    AutoRoute(
      initial: true,
      path: RouteName.root,
      page: RootTabsPage,
      children: rootTabRoutes,
    ),
    ...privateRoutes,
    ...marketRoutes, // 添加商城相关的路由
    ...sectionRoutes, // 添加专题相关的路由
    ...demoRoutes, // 添加组件列表相关的路由
    ...loginRoutes, // 添加登录相关的路由
    ...toolsRoutes, // 工具相关的路由
    ...stocksRoutes, // 库存相关路由
    ...shopRoutes, // 店铺相关路由
    ...orderRoutes, // 订单相关路由
    ...settingsRoutes, // 设置相关路由界面
    ...walletRoutes,
    ...browserRoutes,
    ...steamRoutes,
    AutoRoute(path: RouteName.steamWebViewPage, page: SteamWebViewPage),
    AutoRoute(
        path: RouteName.invisibleSteamWebViewPage,
        page: InvisibleSteamWebViewPage),
    AutoRoute(
        path: RouteName.invisiblePaySolutionWebViewPage,
        page: InvisiblePaySolutionWebViewPage),
    AutoRoute(
        path: RouteName.invisiblePaySolutionTrueMoneyWebViewPage,
        page: InvisiblePaySolutionTrueMoneyWebViewPage),
    AutoRoute(path: RouteName.splashPage, page: SplashPage),
    AutoRoute(path: RouteName.customerServiceCenter, page: CustomerServiceCenter),
    // AutoRoute(path: RouteName.helpCenter, page: HelpCenter),
    // AutoRoute(path: RouteName.helpDetail, page: HelpDetail),
    AutoRoute(path: RouteName.signup, page: SignUpPage),
    AutoRoute(path: RouteName.guideOne, page: GuideOnePage),
    AutoRoute(path: RouteName.guideTwo, page: GuideTwoPage),
    AutoRoute(
        path: RouteName.steamInfo, guards: [AuthGuard], page: SteamInfoPage),
    AutoRoute(
        path: RouteName.orderBy, guards: [AuthGuard], page: WantCreationPage),
    AutoRoute(
        path: RouteName.collectionPage,
        guards: [AuthGuard],
        page: CollectionPage),
    AutoRoute(
        path: RouteName.merchantPage,
        guards: [AuthGuard],
        page: MerchantPage),
    AutoRoute(
        path: RouteName.myMessages, guards: [AuthGuard], page: MessagesPage),
    AutoRoute(path: RouteName.myBuyPay, guards: [AuthGuard], page: BuyPayPage),
    AutoRoute(
        path: RouteName.myWantTabs, guards: [AuthGuard], page: WantTabsPage),
    AutoRoute(
        path: RouteName.myWantReceive,
        guards: [AuthGuard],
        page: WantAccessoryPickerPage),
    AutoRoute(
        path: RouteName.myWantDetail, guards: [AuthGuard], page: WantDetail),
    AutoRoute(path: RouteName.identification, page: IdentificationPage),
    AutoRoute(
        path: RouteName.steamTradeURL, guards: [AuthGuard], page: TradeURLPage),
    AutoRoute(
        path: RouteName.steamAPIKey, guards: [AuthGuard], page: ApiKeyPage),
    AutoRoute(
        path: RouteName.msgSetting, guards: [AuthGuard], page: MsgSettingPage),
    AutoRoute(path: RouteName.safe, guards: [AuthGuard], page: SafePage),
    AutoRoute(path: RouteName.verifyCode, page: VerifyCodePage),
    AutoRoute(path: RouteName.passwordSetting, page: PasswordSettingPage),
    AutoRoute<String>(
        path: RouteName.searchIndexPage,
        guards: [AuthGuard],
        page: SearchIndexPage),
    AutoRoute(
        path: RouteName.changeNickNamePage,
        guards: [AuthGuard],
        page: ChangeNickNamePage),
    AutoRoute(
      path: RouteName.browser,
      page: BrowserPage,
    ),
    AutoRoute(
      path: RouteName.browserTester,
      page: BrowserTestPage,
    ),
    // AutoRoute(path: RouteName.webviewLink,  page: WebViewPage),
  ],
)
class $AppRouter {}
