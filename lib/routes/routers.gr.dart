// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i79;
import 'package:flutter/material.dart' as _i80;
import 'package:openapi/openapi.dart' as _i82;
import 'package:webview_flutter/webview_flutter.dart' as _i84;

import '../pages/app_main/app_main.dart' as _i34;
import '../pages/demo/demo_custom_tab_bar.dart' as _i4;
import '../pages/demo/demo_intl_page.dart' as _i11;
import '../pages/demo/demo_netimage.dart' as _i7;
import '../pages/demo/demo_placeholder_page.dart' as _i12;
import '../pages/demo/demo_screen_rotate.dart' as _i8;
import '../pages/demo/demo_search_enter_page.dart' as _i2;
import '../pages/demo/demo_search_keyword_page.dart' as _i3;
import '../pages/demo/demo_show_gif_page.dart' as _i9;
import '../pages/demo/demo_sliver_appbar_page.dart' as _i10;
import '../pages/demo/demo_tab_app_bar_page.dart' as _i6;
import '../pages/help/help_center.dart' as _i38;
import '../pages/help/help_detail.dart' as _i39;
import '../pages/level_details/level_details.dart' as _i46;
import '../pages/level_details/secondary_details.dart' as _i47;
import '../pages/login/guide_one.dart' as _i43;
import '../pages/login/guide_two.dart' as _i44;
import '../pages/login/login.dart' as _i13;
import '../pages/login/login_by_password.dart' as _i14;
import '../pages/login/password_setting.dart' as _i76;
import '../pages/login/sign_up.dart' as _i42;
import '../pages/login/steam_info.dart' as _i45;
import '../pages/login/verify_code.dart' as _i75;
import '../pages/market/type_detail_page.dart' as _i1;
import '../pages/myself/buy_pay.dart' as _i53;
import '../pages/myself/collection_page.dart' as _i51;
import '../pages/myself/messages.dart' as _i52;
import '../pages/myself/myself.dart' as _i40;
import '../pages/myself/purchase_record/buy_log.dart' as _i54;
import '../pages/myself/quotation_assistant/transaction_quotation_assistant.dart'
    as _i15;
import '../pages/myself/sale_record.dart' as _i59;
import '../pages/myself/sell_ing.dart' as _i57;
import '../pages/myself/sell_log.dart' as _i58;
import '../pages/myself/sell_sending.dart' as _i56;
import '../pages/myself/sells.dart' as _i55;
import '../pages/myself/setting_push.dart' as _i31;
import '../pages/myself/wallet.dart' as _i41;
import '../pages/myself/wallet_charge_log.dart' as _i49;
import '../pages/myself/wallet_flow_log.dart' as _i50;
import '../pages/myself/wanting.dart' as _i62;
import '../pages/order/detail/order_detail_page.dart' as _i28;
import '../pages/order/list/buy_order_page.dart' as _i22;
import '../pages/order/list/buy_order_waiting_pay_page.dart' as _i23;
import '../pages/order/list/buy_order_waiting_receive_page.dart' as _i24;
import '../pages/order/list/buy_order_waiting_send_trade_page.dart' as _i25;
import '../pages/order/list/sell_order_page.dart' as _i26;
import '../pages/order/list/sell_order_waiting_deliver_page.dart' as _i27;
import '../pages/order/order_status_enum.dart' as _i85;
import '../pages/orderby/index.dart' as _i48;
import '../pages/search/search_index_page.dart' as _i77;
import '../pages/settings/about.dart' as _i32;
import '../pages/settings/account_setting.dart' as _i30;
import '../pages/settings/api_key.dart' as _i69;
import '../pages/settings/bind_phone.dart' as _i33;
import '../pages/settings/change_nickname.dart' as _i78;
import '../pages/settings/identification.dart' as _i66;
import '../pages/settings/msg_setting.dart' as _i71;
import '../pages/settings/safe_setting.dart' as _i72;
import '../pages/settings/seller.dart' as _i74;
import '../pages/settings/steam_setting.dart' as _i67;
import '../pages/settings/store_setting.dart' as _i70;
import '../pages/settings/system_setting.dart' as _i29;
import '../pages/settings/trade_url.dart' as _i68;
import '../pages/settings/wechat.dart' as _i73;
import '../pages/shop/shop_setting.dart' as _i21;
import '../pages/splash/splash_page.dart' as _i37;
import '../pages/stocks/confirm_price.dart' as _i17;
import '../pages/stocks/modify_price.dart' as _i20;
import '../pages/stocks/selling_stocks.dart' as _i18;
import '../pages/stocks/steam_to_sell.dart' as _i16;
import '../pages/stocks/stocks_manager.dart' as _i19;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i83;
import '../pages/want/want_detail.dart' as _i63;
import '../pages/want/want_launch.dart' as _i64;
import '../pages/want/want_log.dart' as _i65;
import '../pages/want/want_recv.dart' as _i61;
import '../pages/want/want_tabs.dart' as _i60;
import '../widgets/dialog/demo.dart' as _i5;
import '../widgets/invisible_webview_page.dart' as _i36;
import '../widgets/webview_page.dart' as _i35;
import 'auth_route_guard.dart' as _i81;

class AppRouter extends _i79.RootStackRouter {
  AppRouter(
      {_i80.GlobalKey<_i80.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i81.AuthGuard authGuard;

  @override
  final Map<String, _i79.PageFactory> pagesMap = {
    TypeDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<TypeDetailPageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.TypeDetailPage(
              key: args.key, shortcutsValue: args.shortcutsValue));
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.DemoSearchEnterPage());
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.DemoSearchKeyWordPage());
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.DemoCustomTabBarPage());
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.AppDialogDemoPage(key: args.key));
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.DemoTabAppBarPage());
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.DemoNetImagePage());
    },
    DemoScreenRotateRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i8.DemoScreenRotate());
    },
    DemoShowGifPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i9.DemoShowGifPage());
    },
    DemoSliverAppBarPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i10.DemoSliverAppBarPage());
    },
    DemoIntlPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i11.DemoIntlPage());
    },
    DemoPlaceholderPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i12.DemoPlaceholderPage());
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i13.Login(key: args.key, onResult: args.onResult));
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i14.LoginByPasswordPage(key: args.key, onResult: args.onResult));
    },
    TransactionQuotationAssistantPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i15.TransactionQuotationAssistantPage());
    },
    SteamToSellPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i16.SteamToSellPage());
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.ConfirmPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i18.SellingStockPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i19.StocksManagerPage(
              key: args.key,
              defaultTab: args.defaultTab,
              asRootPage: args.asRootPage));
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i20.ModifyPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    ShopSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i21.ShopSettingPage());
    },
    BuyOrderPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i22.BuyOrderPage());
    },
    BuyOrderWaitingPayPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i23.BuyOrderWaitingPayPage());
    },
    BuyOrderWaitingReceivePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i24.BuyOrderWaitingReceivePage());
    },
    BuyOrderWaitingSendTradePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i25.BuyOrderWaitingSendTradePage());
    },
    SellOrderPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i26.SellOrderPage());
    },
    SellOrderWaitingDeliverPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i27.SellOrderWaitingDeliverPage());
    },
    OrderDetailPageRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<OrderDetailPageRouteArgs>(
          orElse: () =>
              OrderDetailPageRouteArgs(orderId: pathParams.getString('id')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i28.OrderDetailPage(key: args.key, orderId: args.orderId));
    },
    SystemSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i29.SystemSettingPage());
    },
    AccountSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i30.AccountSettingPage());
    },
    SettingPushPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i31.SettingPushPage());
    },
    AboutPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i32.AboutPage());
    },
    BindPhonePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i33.BindPhonePage());
    },
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i34.AppMain(key: args.key, initIndex: args.initIndex));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url'),
              initialCookies: queryParams.get('initialCookies')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i35.WebViewPage(
              args.token, args.title, args.url, args.initialCookies,
              key: args.key));
    },
    InvisibleWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<InvisibleWebViewPageRouteArgs>(
          orElse: () => InvisibleWebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url'),
              initialCookies: queryParams.get('initialCookies')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i36.InvisibleWebViewPage(
              args.token, args.title, args.url, args.initialCookies,
              key: args.key));
    },
    SplashPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i37.SplashPage());
    },
    HelpCenterRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i38.HelpCenter());
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i39.HelpDetail(key: args.key, idx: args.idx));
    },
    MyselfRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i40.Myself());
    },
    WalletPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i41.WalletPage());
    },
    SignUpPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SignUpPageRouteArgs>(
          orElse: () =>
              SignUpPageRouteArgs(accountInfo: queryParams.get('accountInfo')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i42.SignUpPage(args.accountInfo, key: args.key));
    },
    GuideOnePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i43.GuideOnePage());
    },
    GuideTwoPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i44.GuideTwoPage());
    },
    SteamInfoPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SteamInfoPageRouteArgs>(
          orElse: () => SteamInfoPageRouteArgs(
              accountInfo: queryParams.get('accountInfo')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i45.SteamInfoPage(args.accountInfo, key: args.key));
    },
    LevelDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<LevelDetailsRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i46.LevelDetails(
              key: args.key, marketHashName: args.marketHashName));
    },
    SecondaryDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<SecondaryDetailsRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i47.SecondaryDetails(
              key: args.key,
              goodsId: args.goodsId,
              fromMarket: args.fromMarket));
    },
    OrderbyRoute.name: (routeData) {
      final args = routeData.argsAs<OrderbyRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i48.Orderby(key: args.key, marketHashName: args.marketHashName));
    },
    WalletChargeLogPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i49.WalletChargeLogPage());
    },
    WalletFlowLogPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i50.WalletFlowLogPage());
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i51.CollectionPage(
              key: args.key, collectionType: args.collectionType));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i52.MessagesPage(key: args.key, messageType: args.messageType));
    },
    BuyPayPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i53.BuyPayPage());
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i54.BuyLogPage(
              key: args.key,
              orderBySell: args.orderBySell,
              orderFilterType: args.orderFilterType,
              enableNavigationBar: args.enableNavigationBar));
    },
    SellsPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i55.SellsPage());
    },
    SellSendingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i56.SellSendingPage());
    },
    SellingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i57.SellingPage());
    },
    SellLogPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i58.SellLogPage());
    },
    SaleRecordRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i59.SaleRecord());
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>(
          orElse: () => const WantTabsPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i60.WantTabsPage(key: args.key, defaultTab: args.defaultTab));
    },
    WantRecvPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i61.WantRecvPage());
    },
    WantingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i62.WantingPage());
    },
    WantDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WantDetailRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i63.WantDetail(key: args.key, item: args.item));
    },
    WantLaunchPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i64.WantLaunchPage());
    },
    WantLogPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i65.WantLogPage());
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i66.IdentificationPage(key: args.key, params: args.params));
    },
    SteamSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i67.SteamSettingPage());
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i68.TradeURLPage(args.url, key: args.key));
    },
    ApiKeyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () =>
              ApiKeyPageRouteArgs(apiKey: queryParams.optString('api_key')));
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i69.ApiKeyPage(args.apiKey, key: args.key));
    },
    StoreSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i70.StoreSettingPage());
    },
    MsgSettingPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i71.MsgSettingPage());
    },
    SafePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i72.SafePage());
    },
    WechatPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i73.WechatPage());
    },
    SellerPageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i74.SellerPage());
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i75.VerifyCodePage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              onResult: args.onResult));
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i76.PasswordSettingPage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              loginToken: args.loginToken));
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i79.MaterialPageX<String>(
          routeData: routeData,
          child: _i77.SearchIndexPage(
              key: args.key, getKeyWorkResult: args.getKeyWorkResult));
    },
    ChangeNickNamePageRoute.name: (routeData) {
      return _i79.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i78.ChangeNickNamePage());
    }
  };

  @override
  List<_i79.RouteConfig> get routes => [
        _i79.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i79.RouteConfig(TypeDetailPageRoute.name,
            path: '/typeDetailPage', guards: [authGuard]),
        _i79.RouteConfig(DemoSearchEnterPageRoute.name,
            path: '/demo/demoSearchEnter'),
        _i79.RouteConfig(DemoSearchKeyWordPageRoute.name,
            path: '/demo/demoSearchKeyword'),
        _i79.RouteConfig(DemoCustomTabBarPageRoute.name,
            path: '/demo/demoCustomTabBar'),
        _i79.RouteConfig(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage'),
        _i79.RouteConfig(DemoTabAppBarPageRoute.name,
            path: '/demo/demoTabAppBarPage'),
        _i79.RouteConfig(DemoNetImagePageRoute.name,
            path: '/demo/demoNetImagePage'),
        _i79.RouteConfig(DemoScreenRotateRoute.name,
            path: '/demo/demoScreenRotate'),
        _i79.RouteConfig(DemoShowGifPageRoute.name,
            path: '/demo/demoShowGifPage'),
        _i79.RouteConfig(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage'),
        _i79.RouteConfig(DemoIntlPageRoute.name, path: '/demo/demoIntlPage'),
        _i79.RouteConfig(DemoPlaceholderPageRoute.name,
            path: '/demo/demoPlaceholderPage'),
        _i79.RouteConfig(LoginRoute.name, path: '/login'),
        _i79.RouteConfig(LoginByPasswordPageRoute.name,
            path: '/loginByPassword'),
        _i79.RouteConfig(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant', guards: [authGuard]),
        _i79.RouteConfig(SteamToSellPageRoute.name,
            path: 'stocks/steam', guards: [authGuard]),
        _i79.RouteConfig(ConfirmPricePageRoute.name,
            path: 'stocks/steam/sell/confirm', guards: [authGuard]),
        _i79.RouteConfig(SellingStockPageRoute.name,
            path: 'stocks/selling', guards: [authGuard]),
        _i79.RouteConfig(StocksManagerPageRoute.name,
            path: 'stocks/manager', guards: [authGuard]),
        _i79.RouteConfig(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify', guards: [authGuard]),
        _i79.RouteConfig(ShopSettingPageRoute.name, path: 'shop/setting'),
        _i79.RouteConfig(BuyOrderPageRoute.name,
            path: 'orders/buy/', guards: [authGuard]),
        _i79.RouteConfig(BuyOrderWaitingPayPageRoute.name,
            path: 'orders/buy/waiting_pay', guards: [authGuard]),
        _i79.RouteConfig(BuyOrderWaitingReceivePageRoute.name,
            path: 'orders/buy/waiting_receive', guards: [authGuard]),
        _i79.RouteConfig(BuyOrderWaitingSendTradePageRoute.name,
            path: 'orders/buy/waiting_send_trade', guards: [authGuard]),
        _i79.RouteConfig(SellOrderPageRoute.name,
            path: 'orders/sell/', guards: [authGuard]),
        _i79.RouteConfig(SellOrderWaitingDeliverPageRoute.name,
            path: 'orders/sell/waiting_deliver', guards: [authGuard]),
        _i79.RouteConfig(OrderDetailPageRoute.name,
            path: 'orders/:id', guards: [authGuard]),
        _i79.RouteConfig(SystemSettingPageRoute.name,
            path: '/my/settings', guards: [authGuard]),
        _i79.RouteConfig(AccountSettingPageRoute.name,
            path: '/accountSettings'),
        _i79.RouteConfig(SettingPushPageRoute.name,
            path: '/settings/SettingPushPage', guards: [authGuard]),
        _i79.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i79.RouteConfig(BindPhonePageRoute.name,
            path: '/my/bindPhone', guards: [authGuard]),
        _i79.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i79.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i79.RouteConfig(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView'),
        _i79.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i79.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i79.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i79.RouteConfig(MyselfRoute.name,
            path: '/myself', guards: [authGuard]),
        _i79.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i79.RouteConfig(SignUpPageRoute.name, path: '/signup'),
        _i79.RouteConfig(GuideOnePageRoute.name, path: '/guideOne'),
        _i79.RouteConfig(GuideTwoPageRoute.name, path: '/guideTwo'),
        _i79.RouteConfig(SteamInfoPageRoute.name,
            path: '/steamInfo', guards: [authGuard]),
        _i79.RouteConfig(LevelDetailsRoute.name,
            path: '/level_details/level_details'),
        _i79.RouteConfig(SecondaryDetailsRoute.name,
            path: '/level_details/secondaryDetails', guards: [authGuard]),
        _i79.RouteConfig(OrderbyRoute.name,
            path: '/orderby/index', guards: [authGuard]),
        _i79.RouteConfig(WalletChargeLogPageRoute.name,
            path: '/my/wallet/charge', guards: [authGuard]),
        _i79.RouteConfig(WalletFlowLogPageRoute.name,
            path: '/my/wallet/flow', guards: [authGuard]),
        _i79.RouteConfig(CollectionPageRoute.name,
            path: '/my/follow', guards: [authGuard]),
        _i79.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i79.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i79.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i79.RouteConfig(SellsPageRoute.name,
            path: '/my/sells', guards: [authGuard]),
        _i79.RouteConfig(SellSendingPageRoute.name,
            path: '/my/sell/sending', guards: [authGuard]),
        _i79.RouteConfig(SellingPageRoute.name,
            path: '/my/sell/ing', guards: [authGuard]),
        _i79.RouteConfig(SellLogPageRoute.name,
            path: '/my/sell/log', guards: [authGuard]),
        _i79.RouteConfig(SaleRecordRoute.name,
            path: '/my/sale/record', guards: [authGuard]),
        _i79.RouteConfig(WantTabsPageRoute.name,
            path: '/my/want/tabs', guards: [authGuard]),
        _i79.RouteConfig(WantRecvPageRoute.name,
            path: '/my/want/recv', guards: [authGuard]),
        _i79.RouteConfig(WantingPageRoute.name,
            path: '/my/want/ing', guards: [authGuard]),
        _i79.RouteConfig(WantDetailRoute.name,
            path: '/my/want/detail', guards: [authGuard]),
        _i79.RouteConfig(WantLaunchPageRoute.name,
            path: '/my/want/launch', guards: [authGuard]),
        _i79.RouteConfig(WantLogPageRoute.name,
            path: '/my/want/log', guards: [authGuard]),
        _i79.RouteConfig(IdentificationPageRoute.name,
            path: '/settings/identification'),
        _i79.RouteConfig(SteamSettingPageRoute.name,
            path: '/settings/steam', guards: [authGuard]),
        _i79.RouteConfig(TradeURLPageRoute.name,
            path: '/settings/steam/url', guards: [authGuard]),
        _i79.RouteConfig(ApiKeyPageRoute.name,
            path: '/settings/steam/api', guards: [authGuard]),
        _i79.RouteConfig(StoreSettingPageRoute.name,
            path: '/settings/store', guards: [authGuard]),
        _i79.RouteConfig(MsgSettingPageRoute.name,
            path: '/settings/msg', guards: [authGuard]),
        _i79.RouteConfig(SafePageRoute.name,
            path: '/settings/safe', guards: [authGuard]),
        _i79.RouteConfig(WechatPageRoute.name,
            path: '/settings/wechat', guards: [authGuard]),
        _i79.RouteConfig(SellerPageRoute.name,
            path: '/settings/seller', guards: [authGuard]),
        _i79.RouteConfig(VerifyCodePageRoute.name, path: '/verifycode'),
        _i79.RouteConfig(PasswordSettingPageRoute.name,
            path: '/passwordSetting'),
        _i79.RouteConfig(SearchIndexPageRoute.name,
            path: '/searchIndexPage', guards: [authGuard]),
        _i79.RouteConfig(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage')
      ];
}

/// generated route for
/// [_i1.TypeDetailPage]
class TypeDetailPageRoute extends _i79.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({_i80.Key? key, required String shortcutsValue})
      : super(TypeDetailPageRoute.name,
            path: '/typeDetailPage',
            args: TypeDetailPageRouteArgs(
                key: key, shortcutsValue: shortcutsValue));

  static const String name = 'TypeDetailPageRoute';
}

class TypeDetailPageRouteArgs {
  const TypeDetailPageRouteArgs({this.key, required this.shortcutsValue});

  final _i80.Key? key;

  final String shortcutsValue;

  @override
  String toString() {
    return 'TypeDetailPageRouteArgs{key: $key, shortcutsValue: $shortcutsValue}';
  }
}

/// generated route for
/// [_i2.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i79.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(DemoSearchEnterPageRoute.name, path: '/demo/demoSearchEnter');

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i3.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i79.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(DemoSearchKeyWordPageRoute.name, path: '/demo/demoSearchKeyword');

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i4.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i79.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(DemoCustomTabBarPageRoute.name, path: '/demo/demoCustomTabBar');

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i5.AppDialogDemoPage]
class AppDialogDemoPageRoute
    extends _i79.PageRouteInfo<AppDialogDemoPageRouteArgs> {
  AppDialogDemoPageRoute({_i80.Key? key})
      : super(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage',
            args: AppDialogDemoPageRouteArgs(key: key));

  static const String name = 'AppDialogDemoPageRoute';
}

class AppDialogDemoPageRouteArgs {
  const AppDialogDemoPageRouteArgs({this.key});

  final _i80.Key? key;

  @override
  String toString() {
    return 'AppDialogDemoPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i6.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i79.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(DemoTabAppBarPageRoute.name, path: '/demo/demoTabAppBarPage');

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i7.DemoNetImagePage]
class DemoNetImagePageRoute extends _i79.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(DemoNetImagePageRoute.name, path: '/demo/demoNetImagePage');

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i8.DemoScreenRotate]
class DemoScreenRotateRoute extends _i79.PageRouteInfo<void> {
  const DemoScreenRotateRoute()
      : super(DemoScreenRotateRoute.name, path: '/demo/demoScreenRotate');

  static const String name = 'DemoScreenRotateRoute';
}

/// generated route for
/// [_i9.DemoShowGifPage]
class DemoShowGifPageRoute extends _i79.PageRouteInfo<void> {
  const DemoShowGifPageRoute()
      : super(DemoShowGifPageRoute.name, path: '/demo/demoShowGifPage');

  static const String name = 'DemoShowGifPageRoute';
}

/// generated route for
/// [_i10.DemoSliverAppBarPage]
class DemoSliverAppBarPageRoute extends _i79.PageRouteInfo<void> {
  const DemoSliverAppBarPageRoute()
      : super(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage');

  static const String name = 'DemoSliverAppBarPageRoute';
}

/// generated route for
/// [_i11.DemoIntlPage]
class DemoIntlPageRoute extends _i79.PageRouteInfo<void> {
  const DemoIntlPageRoute()
      : super(DemoIntlPageRoute.name, path: '/demo/demoIntlPage');

  static const String name = 'DemoIntlPageRoute';
}

/// generated route for
/// [_i12.DemoPlaceholderPage]
class DemoPlaceholderPageRoute extends _i79.PageRouteInfo<void> {
  const DemoPlaceholderPageRoute()
      : super(DemoPlaceholderPageRoute.name, path: '/demo/demoPlaceholderPage');

  static const String name = 'DemoPlaceholderPageRoute';
}

/// generated route for
/// [_i13.Login]
class LoginRoute extends _i79.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i80.Key? key, void Function({_i82.Account? user})? onResult})
      : super(LoginRoute.name,
            path: '/login', args: LoginRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.onResult});

  final _i80.Key? key;

  final void Function({_i82.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i14.LoginByPasswordPage]
class LoginByPasswordPageRoute
    extends _i79.PageRouteInfo<LoginByPasswordPageRouteArgs> {
  LoginByPasswordPageRoute(
      {_i80.Key? key, void Function({_i82.Account? user})? onResult})
      : super(LoginByPasswordPageRoute.name,
            path: '/loginByPassword',
            args: LoginByPasswordPageRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginByPasswordPageRoute';
}

class LoginByPasswordPageRouteArgs {
  const LoginByPasswordPageRouteArgs({this.key, this.onResult});

  final _i80.Key? key;

  final void Function({_i82.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginByPasswordPageRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i15.TransactionQuotationAssistantPage]
class TransactionQuotationAssistantPageRoute extends _i79.PageRouteInfo<void> {
  const TransactionQuotationAssistantPageRoute()
      : super(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant');

  static const String name = 'TransactionQuotationAssistantPageRoute';
}

/// generated route for
/// [_i16.SteamToSellPage]
class SteamToSellPageRoute extends _i79.PageRouteInfo<void> {
  const SteamToSellPageRoute()
      : super(SteamToSellPageRoute.name, path: 'stocks/steam');

  static const String name = 'SteamToSellPageRoute';
}

/// generated route for
/// [_i17.ConfirmPricePage]
class ConfirmPricePageRoute
    extends _i79.PageRouteInfo<ConfirmPricePageRouteArgs> {
  ConfirmPricePageRoute(
      {_i80.Key? key,
      required List<_i83.ModifyPriceStockDate> items,
      void Function()? onSuccess})
      : super(ConfirmPricePageRoute.name,
            path: 'stocks/steam/sell/confirm',
            args: ConfirmPricePageRouteArgs(
                key: key, items: items, onSuccess: onSuccess));

  static const String name = 'ConfirmPricePageRoute';
}

class ConfirmPricePageRouteArgs {
  const ConfirmPricePageRouteArgs(
      {this.key, required this.items, this.onSuccess});

  final _i80.Key? key;

  final List<_i83.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ConfirmPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i18.SellingStockPage]
class SellingStockPageRoute
    extends _i79.PageRouteInfo<SellingStockPageRouteArgs> {
  SellingStockPageRoute({_i80.Key? key, bool enableNavigationBar = false})
      : super(SellingStockPageRoute.name,
            path: 'stocks/selling',
            args: SellingStockPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'SellingStockPageRoute';
}

class SellingStockPageRouteArgs {
  const SellingStockPageRouteArgs({this.key, this.enableNavigationBar = false});

  final _i80.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SellingStockPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i19.StocksManagerPage]
class StocksManagerPageRoute
    extends _i79.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute(
      {_i80.Key? key,
      _i19.StocksManagerPageTab defaultTab = _i19.StocksManagerPageTab.stocks,
      bool asRootPage = false})
      : super(StocksManagerPageRoute.name,
            path: 'stocks/manager',
            args: StocksManagerPageRouteArgs(
                key: key, defaultTab: defaultTab, asRootPage: asRootPage));

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs(
      {this.key,
      this.defaultTab = _i19.StocksManagerPageTab.stocks,
      this.asRootPage = false});

  final _i80.Key? key;

  final _i19.StocksManagerPageTab defaultTab;

  final bool asRootPage;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab, asRootPage: $asRootPage}';
  }
}

/// generated route for
/// [_i20.ModifyPricePage]
class ModifyPricePageRoute
    extends _i79.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute(
      {_i80.Key? key,
      required List<_i83.ModifyPriceStockDate> items,
      void Function()? onSuccess})
      : super(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify',
            args: ModifyPricePageRouteArgs(
                key: key, items: items, onSuccess: onSuccess));

  static const String name = 'ModifyPricePageRoute';
}

class ModifyPricePageRouteArgs {
  const ModifyPricePageRouteArgs(
      {this.key, required this.items, this.onSuccess});

  final _i80.Key? key;

  final List<_i83.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i21.ShopSettingPage]
class ShopSettingPageRoute extends _i79.PageRouteInfo<void> {
  const ShopSettingPageRoute()
      : super(ShopSettingPageRoute.name, path: 'shop/setting');

  static const String name = 'ShopSettingPageRoute';
}

/// generated route for
/// [_i22.BuyOrderPage]
class BuyOrderPageRoute extends _i79.PageRouteInfo<void> {
  const BuyOrderPageRoute()
      : super(BuyOrderPageRoute.name, path: 'orders/buy/');

  static const String name = 'BuyOrderPageRoute';
}

/// generated route for
/// [_i23.BuyOrderWaitingPayPage]
class BuyOrderWaitingPayPageRoute extends _i79.PageRouteInfo<void> {
  const BuyOrderWaitingPayPageRoute()
      : super(BuyOrderWaitingPayPageRoute.name, path: 'orders/buy/waiting_pay');

  static const String name = 'BuyOrderWaitingPayPageRoute';
}

/// generated route for
/// [_i24.BuyOrderWaitingReceivePage]
class BuyOrderWaitingReceivePageRoute extends _i79.PageRouteInfo<void> {
  const BuyOrderWaitingReceivePageRoute()
      : super(BuyOrderWaitingReceivePageRoute.name,
            path: 'orders/buy/waiting_receive');

  static const String name = 'BuyOrderWaitingReceivePageRoute';
}

/// generated route for
/// [_i25.BuyOrderWaitingSendTradePage]
class BuyOrderWaitingSendTradePageRoute extends _i79.PageRouteInfo<void> {
  const BuyOrderWaitingSendTradePageRoute()
      : super(BuyOrderWaitingSendTradePageRoute.name,
            path: 'orders/buy/waiting_send_trade');

  static const String name = 'BuyOrderWaitingSendTradePageRoute';
}

/// generated route for
/// [_i26.SellOrderPage]
class SellOrderPageRoute extends _i79.PageRouteInfo<void> {
  const SellOrderPageRoute()
      : super(SellOrderPageRoute.name, path: 'orders/sell/');

  static const String name = 'SellOrderPageRoute';
}

/// generated route for
/// [_i27.SellOrderWaitingDeliverPage]
class SellOrderWaitingDeliverPageRoute extends _i79.PageRouteInfo<void> {
  const SellOrderWaitingDeliverPageRoute()
      : super(SellOrderWaitingDeliverPageRoute.name,
            path: 'orders/sell/waiting_deliver');

  static const String name = 'SellOrderWaitingDeliverPageRoute';
}

/// generated route for
/// [_i28.OrderDetailPage]
class OrderDetailPageRoute
    extends _i79.PageRouteInfo<OrderDetailPageRouteArgs> {
  OrderDetailPageRoute({_i80.Key? key, required String orderId})
      : super(OrderDetailPageRoute.name,
            path: 'orders/:id',
            args: OrderDetailPageRouteArgs(key: key, orderId: orderId),
            rawPathParams: {'id': orderId});

  static const String name = 'OrderDetailPageRoute';
}

class OrderDetailPageRouteArgs {
  const OrderDetailPageRouteArgs({this.key, required this.orderId});

  final _i80.Key? key;

  final String orderId;

  @override
  String toString() {
    return 'OrderDetailPageRouteArgs{key: $key, orderId: $orderId}';
  }
}

/// generated route for
/// [_i29.SystemSettingPage]
class SystemSettingPageRoute extends _i79.PageRouteInfo<void> {
  const SystemSettingPageRoute()
      : super(SystemSettingPageRoute.name, path: '/my/settings');

  static const String name = 'SystemSettingPageRoute';
}

/// generated route for
/// [_i30.AccountSettingPage]
class AccountSettingPageRoute extends _i79.PageRouteInfo<void> {
  const AccountSettingPageRoute()
      : super(AccountSettingPageRoute.name, path: '/accountSettings');

  static const String name = 'AccountSettingPageRoute';
}

/// generated route for
/// [_i31.SettingPushPage]
class SettingPushPageRoute extends _i79.PageRouteInfo<void> {
  const SettingPushPageRoute()
      : super(SettingPushPageRoute.name, path: '/settings/SettingPushPage');

  static const String name = 'SettingPushPageRoute';
}

/// generated route for
/// [_i32.AboutPage]
class AboutPageRoute extends _i79.PageRouteInfo<void> {
  const AboutPageRoute()
      : super(AboutPageRoute.name, path: '/myself/settings/about');

  static const String name = 'AboutPageRoute';
}

/// generated route for
/// [_i33.BindPhonePage]
class BindPhonePageRoute extends _i79.PageRouteInfo<void> {
  const BindPhonePageRoute()
      : super(BindPhonePageRoute.name, path: '/my/bindPhone');

  static const String name = 'BindPhonePageRoute';
}

/// generated route for
/// [_i34.AppMain]
class AppMainRoute extends _i79.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i80.Key? key, int initIndex = 0})
      : super(AppMainRoute.name,
            path: '/appMain',
            args: AppMainRouteArgs(key: key, initIndex: initIndex));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.initIndex = 0});

  final _i80.Key? key;

  final int initIndex;

  @override
  String toString() {
    return 'AppMainRouteArgs{key: $key, initIndex: $initIndex}';
  }
}

/// generated route for
/// [_i35.WebViewPage]
class WebViewPageRoute extends _i79.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i84.WebViewCookie>? initialCookies,
      _i80.Key? key})
      : super(WebViewPageRoute.name,
            path: '/webView',
            args: WebViewPageRouteArgs(
                token: token,
                title: title,
                url: url,
                initialCookies: initialCookies,
                key: key),
            rawQueryParams: {
              'token': token,
              'title': title,
              'url': url,
              'initialCookies': initialCookies
            });

  static const String name = 'WebViewPageRoute';
}

class WebViewPageRouteArgs {
  const WebViewPageRouteArgs(
      {required this.token,
      required this.title,
      required this.url,
      required this.initialCookies,
      this.key});

  final String? token;

  final String? title;

  final String? url;

  final List<_i84.WebViewCookie>? initialCookies;

  final _i80.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i36.InvisibleWebViewPage]
class InvisibleWebViewPageRoute
    extends _i79.PageRouteInfo<InvisibleWebViewPageRouteArgs> {
  InvisibleWebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i84.WebViewCookie>? initialCookies,
      _i80.Key? key})
      : super(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView',
            args: InvisibleWebViewPageRouteArgs(
                token: token,
                title: title,
                url: url,
                initialCookies: initialCookies,
                key: key),
            rawQueryParams: {
              'token': token,
              'title': title,
              'url': url,
              'initialCookies': initialCookies
            });

  static const String name = 'InvisibleWebViewPageRoute';
}

class InvisibleWebViewPageRouteArgs {
  const InvisibleWebViewPageRouteArgs(
      {required this.token,
      required this.title,
      required this.url,
      required this.initialCookies,
      this.key});

  final String? token;

  final String? title;

  final String? url;

  final List<_i84.WebViewCookie>? initialCookies;

  final _i80.Key? key;

  @override
  String toString() {
    return 'InvisibleWebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i37.SplashPage]
class SplashPageRoute extends _i79.PageRouteInfo<void> {
  const SplashPageRoute() : super(SplashPageRoute.name, path: '/splashPage');

  static const String name = 'SplashPageRoute';
}

/// generated route for
/// [_i38.HelpCenter]
class HelpCenterRoute extends _i79.PageRouteInfo<void> {
  const HelpCenterRoute() : super(HelpCenterRoute.name, path: '/help');

  static const String name = 'HelpCenterRoute';
}

/// generated route for
/// [_i39.HelpDetail]
class HelpDetailRoute extends _i79.PageRouteInfo<HelpDetailRouteArgs> {
  HelpDetailRoute({_i80.Key? key, required int idx})
      : super(HelpDetailRoute.name,
            path: '/help/detail',
            args: HelpDetailRouteArgs(key: key, idx: idx));

  static const String name = 'HelpDetailRoute';
}

class HelpDetailRouteArgs {
  const HelpDetailRouteArgs({this.key, required this.idx});

  final _i80.Key? key;

  final int idx;

  @override
  String toString() {
    return 'HelpDetailRouteArgs{key: $key, idx: $idx}';
  }
}

/// generated route for
/// [_i40.Myself]
class MyselfRoute extends _i79.PageRouteInfo<void> {
  const MyselfRoute() : super(MyselfRoute.name, path: '/myself');

  static const String name = 'MyselfRoute';
}

/// generated route for
/// [_i41.WalletPage]
class WalletPageRoute extends _i79.PageRouteInfo<void> {
  const WalletPageRoute() : super(WalletPageRoute.name, path: '/my/wallet');

  static const String name = 'WalletPageRoute';
}

/// generated route for
/// [_i42.SignUpPage]
class SignUpPageRoute extends _i79.PageRouteInfo<SignUpPageRouteArgs> {
  SignUpPageRoute(
      {required _i82.PackAccountRegedit? accountInfo, _i80.Key? key})
      : super(SignUpPageRoute.name,
            path: '/signup',
            args: SignUpPageRouteArgs(accountInfo: accountInfo, key: key),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SignUpPageRoute';
}

class SignUpPageRouteArgs {
  const SignUpPageRouteArgs({required this.accountInfo, this.key});

  final _i82.PackAccountRegedit? accountInfo;

  final _i80.Key? key;

  @override
  String toString() {
    return 'SignUpPageRouteArgs{accountInfo: $accountInfo, key: $key}';
  }
}

/// generated route for
/// [_i43.GuideOnePage]
class GuideOnePageRoute extends _i79.PageRouteInfo<void> {
  const GuideOnePageRoute() : super(GuideOnePageRoute.name, path: '/guideOne');

  static const String name = 'GuideOnePageRoute';
}

/// generated route for
/// [_i44.GuideTwoPage]
class GuideTwoPageRoute extends _i79.PageRouteInfo<void> {
  const GuideTwoPageRoute() : super(GuideTwoPageRoute.name, path: '/guideTwo');

  static const String name = 'GuideTwoPageRoute';
}

/// generated route for
/// [_i45.SteamInfoPage]
class SteamInfoPageRoute extends _i79.PageRouteInfo<SteamInfoPageRouteArgs> {
  SteamInfoPageRoute(
      {required _i82.PackAccountRegedit? accountInfo, _i80.Key? key})
      : super(SteamInfoPageRoute.name,
            path: '/steamInfo',
            args: SteamInfoPageRouteArgs(accountInfo: accountInfo, key: key),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SteamInfoPageRoute';
}

class SteamInfoPageRouteArgs {
  const SteamInfoPageRouteArgs({required this.accountInfo, this.key});

  final _i82.PackAccountRegedit? accountInfo;

  final _i80.Key? key;

  @override
  String toString() {
    return 'SteamInfoPageRouteArgs{accountInfo: $accountInfo, key: $key}';
  }
}

/// generated route for
/// [_i46.LevelDetails]
class LevelDetailsRoute extends _i79.PageRouteInfo<LevelDetailsRouteArgs> {
  LevelDetailsRoute({_i80.Key? key, required String marketHashName})
      : super(LevelDetailsRoute.name,
            path: '/level_details/level_details',
            args: LevelDetailsRouteArgs(
                key: key, marketHashName: marketHashName));

  static const String name = 'LevelDetailsRoute';
}

class LevelDetailsRouteArgs {
  const LevelDetailsRouteArgs({this.key, required this.marketHashName});

  final _i80.Key? key;

  final String marketHashName;

  @override
  String toString() {
    return 'LevelDetailsRouteArgs{key: $key, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i47.SecondaryDetails]
class SecondaryDetailsRoute
    extends _i79.PageRouteInfo<SecondaryDetailsRouteArgs> {
  SecondaryDetailsRoute({_i80.Key? key, required int goodsId, bool? fromMarket})
      : super(SecondaryDetailsRoute.name,
            path: '/level_details/secondaryDetails',
            args: SecondaryDetailsRouteArgs(
                key: key, goodsId: goodsId, fromMarket: fromMarket));

  static const String name = 'SecondaryDetailsRoute';
}

class SecondaryDetailsRouteArgs {
  const SecondaryDetailsRouteArgs(
      {this.key, required this.goodsId, this.fromMarket});

  final _i80.Key? key;

  final int goodsId;

  final bool? fromMarket;

  @override
  String toString() {
    return 'SecondaryDetailsRouteArgs{key: $key, goodsId: $goodsId, fromMarket: $fromMarket}';
  }
}

/// generated route for
/// [_i48.Orderby]
class OrderbyRoute extends _i79.PageRouteInfo<OrderbyRouteArgs> {
  OrderbyRoute({_i80.Key? key, required String? marketHashName})
      : super(OrderbyRoute.name,
            path: '/orderby/index',
            args: OrderbyRouteArgs(key: key, marketHashName: marketHashName));

  static const String name = 'OrderbyRoute';
}

class OrderbyRouteArgs {
  const OrderbyRouteArgs({this.key, required this.marketHashName});

  final _i80.Key? key;

  final String? marketHashName;

  @override
  String toString() {
    return 'OrderbyRouteArgs{key: $key, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i49.WalletChargeLogPage]
class WalletChargeLogPageRoute extends _i79.PageRouteInfo<void> {
  const WalletChargeLogPageRoute()
      : super(WalletChargeLogPageRoute.name, path: '/my/wallet/charge');

  static const String name = 'WalletChargeLogPageRoute';
}

/// generated route for
/// [_i50.WalletFlowLogPage]
class WalletFlowLogPageRoute extends _i79.PageRouteInfo<void> {
  const WalletFlowLogPageRoute()
      : super(WalletFlowLogPageRoute.name, path: '/my/wallet/flow');

  static const String name = 'WalletFlowLogPageRoute';
}

/// generated route for
/// [_i51.CollectionPage]
class CollectionPageRoute extends _i79.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute(
      {_i80.Key? key, required _i51.CollectionType collectionType})
      : super(CollectionPageRoute.name,
            path: '/my/follow',
            args: CollectionPageRouteArgs(
                key: key, collectionType: collectionType));

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({this.key, required this.collectionType});

  final _i80.Key? key;

  final _i51.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i52.MessagesPage]
class MessagesPageRoute extends _i79.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i80.Key? key, _i52.MessageType? messageType})
      : super(MessagesPageRoute.name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, messageType: messageType));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.messageType});

  final _i80.Key? key;

  final _i52.MessageType? messageType;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, messageType: $messageType}';
  }
}

/// generated route for
/// [_i53.BuyPayPage]
class BuyPayPageRoute extends _i79.PageRouteInfo<void> {
  const BuyPayPageRoute() : super(BuyPayPageRoute.name, path: '/my/buy/pay');

  static const String name = 'BuyPayPageRoute';
}

/// generated route for
/// [_i54.BuyLogPage]
class BuyLogPageRoute extends _i79.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute(
      {_i80.Key? key,
      required bool orderBySell,
      required _i85.OrderStatusEnum orderFilterType,
      bool enableNavigationBar = true})
      : super(BuyLogPageRoute.name,
            path: '/my/buy/log',
            args: BuyLogPageRouteArgs(
                key: key,
                orderBySell: orderBySell,
                orderFilterType: orderFilterType,
                enableNavigationBar: enableNavigationBar));

  static const String name = 'BuyLogPageRoute';
}

class BuyLogPageRouteArgs {
  const BuyLogPageRouteArgs(
      {this.key,
      required this.orderBySell,
      required this.orderFilterType,
      this.enableNavigationBar = true});

  final _i80.Key? key;

  final bool orderBySell;

  final _i85.OrderStatusEnum orderFilterType;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, orderBySell: $orderBySell, orderFilterType: $orderFilterType, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i55.SellsPage]
class SellsPageRoute extends _i79.PageRouteInfo<void> {
  const SellsPageRoute() : super(SellsPageRoute.name, path: '/my/sells');

  static const String name = 'SellsPageRoute';
}

/// generated route for
/// [_i56.SellSendingPage]
class SellSendingPageRoute extends _i79.PageRouteInfo<void> {
  const SellSendingPageRoute()
      : super(SellSendingPageRoute.name, path: '/my/sell/sending');

  static const String name = 'SellSendingPageRoute';
}

/// generated route for
/// [_i57.SellingPage]
class SellingPageRoute extends _i79.PageRouteInfo<void> {
  const SellingPageRoute() : super(SellingPageRoute.name, path: '/my/sell/ing');

  static const String name = 'SellingPageRoute';
}

/// generated route for
/// [_i58.SellLogPage]
class SellLogPageRoute extends _i79.PageRouteInfo<void> {
  const SellLogPageRoute() : super(SellLogPageRoute.name, path: '/my/sell/log');

  static const String name = 'SellLogPageRoute';
}

/// generated route for
/// [_i59.SaleRecord]
class SaleRecordRoute extends _i79.PageRouteInfo<void> {
  const SaleRecordRoute()
      : super(SaleRecordRoute.name, path: '/my/sale/record');

  static const String name = 'SaleRecordRoute';
}

/// generated route for
/// [_i60.WantTabsPage]
class WantTabsPageRoute extends _i79.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute(
      {_i80.Key? key,
      _i60.WantTabsPageTab defaultTab = _i60.WantTabsPageTab.launch})
      : super(WantTabsPageRoute.name,
            path: '/my/want/tabs',
            args: WantTabsPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs(
      {this.key, this.defaultTab = _i60.WantTabsPageTab.launch});

  final _i80.Key? key;

  final _i60.WantTabsPageTab defaultTab;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i61.WantRecvPage]
class WantRecvPageRoute extends _i79.PageRouteInfo<void> {
  const WantRecvPageRoute()
      : super(WantRecvPageRoute.name, path: '/my/want/recv');

  static const String name = 'WantRecvPageRoute';
}

/// generated route for
/// [_i62.WantingPage]
class WantingPageRoute extends _i79.PageRouteInfo<void> {
  const WantingPageRoute() : super(WantingPageRoute.name, path: '/my/want/ing');

  static const String name = 'WantingPageRoute';
}

/// generated route for
/// [_i63.WantDetail]
class WantDetailRoute extends _i79.PageRouteInfo<WantDetailRouteArgs> {
  WantDetailRoute({_i80.Key? key, required _i82.Wanted item})
      : super(WantDetailRoute.name,
            path: '/my/want/detail',
            args: WantDetailRouteArgs(key: key, item: item));

  static const String name = 'WantDetailRoute';
}

class WantDetailRouteArgs {
  const WantDetailRouteArgs({this.key, required this.item});

  final _i80.Key? key;

  final _i82.Wanted item;

  @override
  String toString() {
    return 'WantDetailRouteArgs{key: $key, item: $item}';
  }
}

/// generated route for
/// [_i64.WantLaunchPage]
class WantLaunchPageRoute extends _i79.PageRouteInfo<void> {
  const WantLaunchPageRoute()
      : super(WantLaunchPageRoute.name, path: '/my/want/launch');

  static const String name = 'WantLaunchPageRoute';
}

/// generated route for
/// [_i65.WantLogPage]
class WantLogPageRoute extends _i79.PageRouteInfo<void> {
  const WantLogPageRoute() : super(WantLogPageRoute.name, path: '/my/want/log');

  static const String name = 'WantLogPageRoute';
}

/// generated route for
/// [_i66.IdentificationPage]
class IdentificationPageRoute
    extends _i79.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i80.Key? key, required bool params})
      : super(IdentificationPageRoute.name,
            path: '/settings/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, required this.params});

  final _i80.Key? key;

  final bool params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i67.SteamSettingPage]
class SteamSettingPageRoute extends _i79.PageRouteInfo<void> {
  const SteamSettingPageRoute()
      : super(SteamSettingPageRoute.name, path: '/settings/steam');

  static const String name = 'SteamSettingPageRoute';
}

/// generated route for
/// [_i68.TradeURLPage]
class TradeURLPageRoute extends _i79.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({required String? url, _i80.Key? key})
      : super(TradeURLPageRoute.name,
            path: '/settings/steam/url',
            args: TradeURLPageRouteArgs(url: url, key: key),
            rawQueryParams: {'url': url});

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({required this.url, this.key});

  final String? url;

  final _i80.Key? key;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key}';
  }
}

/// generated route for
/// [_i69.ApiKeyPage]
class ApiKeyPageRoute extends _i79.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({required String? apiKey, _i80.Key? key})
      : super(ApiKeyPageRoute.name,
            path: '/settings/steam/api',
            args: ApiKeyPageRouteArgs(apiKey: apiKey, key: key),
            rawQueryParams: {'api_key': apiKey});

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({required this.apiKey, this.key});

  final String? apiKey;

  final _i80.Key? key;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{apiKey: $apiKey, key: $key}';
  }
}

/// generated route for
/// [_i70.StoreSettingPage]
class StoreSettingPageRoute extends _i79.PageRouteInfo<void> {
  const StoreSettingPageRoute()
      : super(StoreSettingPageRoute.name, path: '/settings/store');

  static const String name = 'StoreSettingPageRoute';
}

/// generated route for
/// [_i71.MsgSettingPage]
class MsgSettingPageRoute extends _i79.PageRouteInfo<void> {
  const MsgSettingPageRoute()
      : super(MsgSettingPageRoute.name, path: '/settings/msg');

  static const String name = 'MsgSettingPageRoute';
}

/// generated route for
/// [_i72.SafePage]
class SafePageRoute extends _i79.PageRouteInfo<void> {
  const SafePageRoute() : super(SafePageRoute.name, path: '/settings/safe');

  static const String name = 'SafePageRoute';
}

/// generated route for
/// [_i73.WechatPage]
class WechatPageRoute extends _i79.PageRouteInfo<void> {
  const WechatPageRoute()
      : super(WechatPageRoute.name, path: '/settings/wechat');

  static const String name = 'WechatPageRoute';
}

/// generated route for
/// [_i74.SellerPage]
class SellerPageRoute extends _i79.PageRouteInfo<void> {
  const SellerPageRoute()
      : super(SellerPageRoute.name, path: '/settings/seller');

  static const String name = 'SellerPageRoute';
}

/// generated route for
/// [_i75.VerifyCodePage]
class VerifyCodePageRoute extends _i79.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute(
      {_i80.Key? key,
      required String phoneNumber,
      void Function({_i82.Account? user})? onResult})
      : super(VerifyCodePageRoute.name,
            path: '/verifycode',
            args: VerifyCodePageRouteArgs(
                key: key, phoneNumber: phoneNumber, onResult: onResult));

  static const String name = 'VerifyCodePageRoute';
}

class VerifyCodePageRouteArgs {
  const VerifyCodePageRouteArgs(
      {this.key, required this.phoneNumber, this.onResult});

  final _i80.Key? key;

  final String phoneNumber;

  final void Function({_i82.Account? user})? onResult;

  @override
  String toString() {
    return 'VerifyCodePageRouteArgs{key: $key, phoneNumber: $phoneNumber, onResult: $onResult}';
  }
}

/// generated route for
/// [_i76.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i79.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute(
      {_i80.Key? key, String? phoneNumber, String? loginToken})
      : super(PasswordSettingPageRoute.name,
            path: '/passwordSetting',
            args: PasswordSettingPageRouteArgs(
                key: key, phoneNumber: phoneNumber, loginToken: loginToken));

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs(
      {this.key, this.phoneNumber, this.loginToken});

  final _i80.Key? key;

  final String? phoneNumber;

  final String? loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i77.SearchIndexPage]
class SearchIndexPageRoute
    extends _i79.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({_i80.Key? key, bool? getKeyWorkResult})
      : super(SearchIndexPageRoute.name,
            path: '/searchIndexPage',
            args: SearchIndexPageRouteArgs(
                key: key, getKeyWorkResult: getKeyWorkResult));

  static const String name = 'SearchIndexPageRoute';
}

class SearchIndexPageRouteArgs {
  const SearchIndexPageRouteArgs({this.key, this.getKeyWorkResult});

  final _i80.Key? key;

  final bool? getKeyWorkResult;

  @override
  String toString() {
    return 'SearchIndexPageRouteArgs{key: $key, getKeyWorkResult: $getKeyWorkResult}';
  }
}

/// generated route for
/// [_i78.ChangeNickNamePage]
class ChangeNickNamePageRoute extends _i79.PageRouteInfo<void> {
  const ChangeNickNamePageRoute()
      : super(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage');

  static const String name = 'ChangeNickNamePageRoute';
}
