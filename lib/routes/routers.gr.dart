// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i56;
import 'package:flutter/material.dart' as _i57;
import 'package:openapi/openapi.dart' as _i59;

import '../pages/AppMain/AppMain.dart' as _i16;
import '../pages/demo/demo_custom_tab_bar.dart' as _i4;
import '../pages/demo/demo_netimage.dart' as _i8;
import '../pages/demo/demo_search_enter_page.dart' as _i2;
import '../pages/demo/demo_search_keyword_page.dart' as _i3;
import '../pages/demo/demo_tab_app_bar_page.dart' as _i7;
import '../pages/help/help_center.dart' as _i20;
import '../pages/help/help_detail.dart' as _i21;
import '../pages/jewelryDetails/jewelryDetails.dart' as _i24;
import '../pages/Login/login.dart' as _i9;
import '../pages/Login/login_by_password.dart' as _i10;
import '../pages/Login/password_setting.dart' as _i53;
import '../pages/Login/verify_code.dart' as _i51;
import '../pages/market/type_detail_page.dart' as _i1;
import '../pages/myself/buy_log.dart' as _i31;
import '../pages/myself/buy_offer.dart' as _i30;
import '../pages/myself/buy_pay.dart' as _i29;
import '../pages/myself/collection_page.dart' as _i27;
import '../pages/myself/messages.dart' as _i28;
import '../pages/myself/myself.dart' as _i22;
import '../pages/myself/sell_ing.dart' as _i34;
import '../pages/myself/sell_log.dart' as _i35;
import '../pages/myself/sell_sending.dart' as _i33;
import '../pages/myself/sells.dart' as _i32;
import '../pages/myself/wallet.dart' as _i23;
import '../pages/myself/wallet_charge_log.dart' as _i26;
import '../pages/myself/want_launch.dart' as _i39;
import '../pages/myself/want_log.dart' as _i40;
import '../pages/myself/want_recv.dart' as _i37;
import '../pages/myself/want_tabs.dart' as _i36;
import '../pages/myself/wanting.dart' as _i38;
import '../pages/orderby/index.dart' as _i25;
import '../pages/search/search_index_page.dart' as _i54;
import '../pages/settings/about.dart' as _i19;
import '../pages/settings/account_setting.dart' as _i55;
import '../pages/settings/api_key.dart' as _i44;
import '../pages/settings/identification.dart' as _i41;
import '../pages/settings/msg_setting.dart' as _i47;
import '../pages/settings/safe_setting.dart' as _i48;
import '../pages/settings/seller.dart' as _i50;
import '../pages/settings/steam_setting.dart' as _i42;
import '../pages/settings/store_setting.dart' as _i45;
import '../pages/settings/system_setting.dart' as _i46;
import '../pages/settings/trade_url.dart' as _i43;
import '../pages/settings/wechat.dart' as _i49;
import '../pages/SplashPage/SplashPage.dart' as _i18;
import '../pages/stocks/confirm_price.dart' as _i12;
import '../pages/stocks/modify_price.dart' as _i15;
import '../pages/stocks/selling_stocks.dart' as _i13;
import '../pages/stocks/steam_to_sell.dart' as _i11;
import '../pages/stocks/stocks_manager.dart' as _i14;
import '../pages/stocks/wait_for_sending.dart' as _i52;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i60;
import '../widgets/accessory.dart' as _i5;
import '../widgets/app_dialog.dart' as _i6;
import '../widgets/webview_page.dart' as _i17;
import 'routers.dart' as _i58;

class AppRouter extends _i56.RootStackRouter {
  AppRouter(
      {_i57.GlobalKey<_i57.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i58.AuthGuard authGuard;

  @override
  final Map<String, _i56.PageFactory> pagesMap = {
    TypeDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<TypeDetailPageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.TypeDetailPage(
              key: args.key, shortcutsValue: args.shortcutsValue));
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.DemoSearchEnterPage());
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.DemoSearchKeyWordPage());
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.DemoCustomTabBarPage());
    },
    AccessoryWidgetsPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i5.AccessoryWidgetsPage());
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i6.AppDialogDemoPage(key: args.key));
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.DemoTabAppBarPage());
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i8.DemoNetImagePage());
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.Login(key: args.key, onResult: args.onResult));
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i10.LoginByPasswordPage(key: args.key, onResult: args.onResult));
    },
    SteamToSellPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamToSellPageRouteArgs>(
          orElse: () => const SteamToSellPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i11.SteamToSellPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i12.ConfirmPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i13.SellingStockPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i14.StocksManagerPage(
              key: args.key, defaultTab: args.defaultTab));
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i15.ModifyPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i16.AppMain(key: args.key, params: args.params));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              title: queryParams.optString('title'),
              url: queryParams.optString('url')));
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.WebViewPage(args.title, args.url, key: args.key));
    },
    SplashPageRoute.name: (routeData) {
      final args = routeData.argsAs<SplashPageRouteArgs>(
          orElse: () => const SplashPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i18.SplashPage(key: args.key));
    },
    AboutPageRoute.name: (routeData) {
      final args = routeData.argsAs<AboutPageRouteArgs>(
          orElse: () => const AboutPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i19.AboutPage(key: args.key));
    },
    HelpCenterRoute.name: (routeData) {
      final args = routeData.argsAs<HelpCenterRouteArgs>(
          orElse: () => const HelpCenterRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i20.HelpCenter(key: args.key));
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i21.HelpDetail(key: args.key, idx: args.idx));
    },
    MyselfRoute.name: (routeData) {
      final args = routeData.argsAs<MyselfRouteArgs>(
          orElse: () => const MyselfRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i22.Myself(key: args.key));
    },
    WalletPageRoute.name: (routeData) {
      final args = routeData.argsAs<WalletPageRouteArgs>(
          orElse: () => const WalletPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i23.WalletPage(key: args.key, params: args.params));
    },
    JewelryDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<JewelryDetailsRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i24.JewelryDetails(
              key: args.key,
              itemId: args.itemId,
              name: args.name,
              marketHashName: args.marketHashName));
    },
    DrderbyRoute.name: (routeData) {
      final args = routeData.argsAs<DrderbyRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i25.Drderby(key: args.key, itemId: args.itemId));
    },
    WalletChargeLogPageRoute.name: (routeData) {
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i26.WalletChargeLogPage());
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i27.CollectionPage(
              key: args.key, collectionType: args.collectionType));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i28.MessagesPage(key: args.key, params: args.params));
    },
    BuyPayPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyPayPageRouteArgs>(
          orElse: () => const BuyPayPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i29.BuyPayPage(key: args.key, params: args.params));
    },
    BuyOfferPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyOfferPageRouteArgs>(
          orElse: () => const BuyOfferPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i30.BuyOfferPage(key: args.key, params: args.params));
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>(
          orElse: () => const BuyLogPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i31.BuyLogPage(key: args.key, params: args.params));
    },
    SellsPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellsPageRouteArgs>(
          orElse: () => const SellsPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i32.SellsPage(key: args.key, params: args.params));
    },
    SellSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellSendingPageRouteArgs>(
          orElse: () => const SellSendingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i33.SellSendingPage(key: args.key, params: args.params));
    },
    SellingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingPageRouteArgs>(
          orElse: () => const SellingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i34.SellingPage(key: args.key, params: args.params));
    },
    SellLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellLogPageRouteArgs>(
          orElse: () => const SellLogPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i35.SellLogPage(key: args.key, params: args.params));
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i36.WantTabsPage(
              key: args.key, tabIndex: args.tabIndex, params: args.params));
    },
    WantRecvPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantRecvPageRouteArgs>(
          orElse: () => const WantRecvPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i37.WantRecvPage(key: args.key, params: args.params));
    },
    WantingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantingPageRouteArgs>(
          orElse: () => const WantingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i38.WantingPage(key: args.key, params: args.params));
    },
    WantLaunchPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLaunchPageRouteArgs>(
          orElse: () => const WantLaunchPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i39.WantLaunchPage(key: args.key, params: args.params));
    },
    WantLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLogPageRouteArgs>(
          orElse: () => const WantLogPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i40.WantLogPage(key: args.key, params: args.params));
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>(
          orElse: () => const IdentificationPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i41.IdentificationPage(key: args.key, params: args.params));
    },
    SteamSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamSettingPageRouteArgs>(
          orElse: () => const SteamSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i42.SteamSettingPage(key: args.key, params: args.params));
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i43.TradeURLPage(args.url, key: args.key, params: args.params));
    },
    ApiKeyPageRoute.name: (routeData) {
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () => const ApiKeyPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i44.ApiKeyPage(key: args.key, params: args.params));
    },
    StoreSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<StoreSettingPageRouteArgs>(
          orElse: () => const StoreSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i45.StoreSettingPage(key: args.key, params: args.params));
    },
    SystemSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SystemSettingPageRouteArgs>(
          orElse: () => const SystemSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i46.SystemSettingPage(key: args.key));
    },
    MsgSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<MsgSettingPageRouteArgs>(
          orElse: () => const MsgSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i47.MsgSettingPage(key: args.key, params: args.params));
    },
    SafePageRoute.name: (routeData) {
      final args = routeData.argsAs<SafePageRouteArgs>(
          orElse: () => const SafePageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i48.SafePage(key: args.key));
    },
    WechatPageRoute.name: (routeData) {
      final args = routeData.argsAs<WechatPageRouteArgs>(
          orElse: () => const WechatPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i49.WechatPage(key: args.key, params: args.params));
    },
    SellerPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellerPageRouteArgs>(
          orElse: () => const SellerPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i50.SellerPage(key: args.key, params: args.params));
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i51.VerifyCodePage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              onResult: args.onResult));
    },
    WaitForSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WaitForSendingPageRouteArgs>(
          orElse: () => const WaitForSendingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i52.WaitForSendingPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i53.PasswordSettingPage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              loginToken: args.loginToken));
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i56.MaterialPageX<String>(
          routeData: routeData,
          child: _i54.SearchIndexPage(
              key: args.key, getKeyWorkResult: args.getKeyWorkResult));
    },
    AccountSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<AccountSettingPageRouteArgs>(
          orElse: () => const AccountSettingPageRouteArgs());
      return _i56.MaterialPageX<dynamic>(
          routeData: routeData, child: _i55.AccountSettingPage(key: args.key));
    }
  };

  @override
  List<_i56.RouteConfig> get routes => [
        _i56.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i56.RouteConfig(TypeDetailPageRoute.name, path: '/typeDetailPage'),
        _i56.RouteConfig(DemoSearchEnterPageRoute.name,
            path: '/demo/demoSearchEnter'),
        _i56.RouteConfig(DemoSearchKeyWordPageRoute.name,
            path: '/demo/demoSearchKeyword'),
        _i56.RouteConfig(DemoCustomTabBarPageRoute.name,
            path: '/demo/demoCustomTabBar'),
        _i56.RouteConfig(AccessoryWidgetsPageRoute.name,
            path: '/demo/accessoryWidgetsPage'),
        _i56.RouteConfig(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage'),
        _i56.RouteConfig(DemoTabAppBarPageRoute.name,
            path: '/demo/demoTabAppBarPage'),
        _i56.RouteConfig(DemoNetImagePageRoute.name,
            path: '/demo/demoNetImagePage'),
        _i56.RouteConfig(LoginRoute.name, path: '/login'),
        _i56.RouteConfig(LoginByPasswordPageRoute.name,
            path: '/loginByPassword'),
        _i56.RouteConfig(SteamToSellPageRoute.name,
            path: 'stocks/steam', guards: [authGuard]),
        _i56.RouteConfig(ConfirmPricePageRoute.name,
            path: 'stocks/steam/sell/confirm', guards: [authGuard]),
        _i56.RouteConfig(SellingStockPageRoute.name,
            path: 'stocks/selling', guards: [authGuard]),
        _i56.RouteConfig(StocksManagerPageRoute.name,
            path: 'stocks/manager', guards: [authGuard]),
        _i56.RouteConfig(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify', guards: [authGuard]),
        _i56.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i56.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i56.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i56.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i56.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i56.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i56.RouteConfig(MyselfRoute.name,
            path: '/myself', guards: [authGuard]),
        _i56.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i56.RouteConfig(JewelryDetailsRoute.name,
            path: '/jewelryDetails/jewelryDetails', guards: [authGuard]),
        _i56.RouteConfig(DrderbyRoute.name,
            path: '/orderby/index', guards: [authGuard]),
        _i56.RouteConfig(WalletChargeLogPageRoute.name,
            path: '/my/wallet/charge', guards: [authGuard]),
        _i56.RouteConfig(CollectionPageRoute.name,
            path: '/my/follow', guards: [authGuard]),
        _i56.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i56.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i56.RouteConfig(BuyOfferPageRoute.name,
            path: '/my/buy/offer', guards: [authGuard]),
        _i56.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i56.RouteConfig(SellsPageRoute.name,
            path: '/my/sells', guards: [authGuard]),
        _i56.RouteConfig(SellSendingPageRoute.name,
            path: '/my/sell/sending', guards: [authGuard]),
        _i56.RouteConfig(SellingPageRoute.name,
            path: '/my/sell/ing', guards: [authGuard]),
        _i56.RouteConfig(SellLogPageRoute.name,
            path: '/my/sell/log', guards: [authGuard]),
        _i56.RouteConfig(WantTabsPageRoute.name,
            path: '/my/want/tabs', guards: [authGuard]),
        _i56.RouteConfig(WantRecvPageRoute.name,
            path: '/my/want/recv', guards: [authGuard]),
        _i56.RouteConfig(WantingPageRoute.name,
            path: '/my/want/ing', guards: [authGuard]),
        _i56.RouteConfig(WantLaunchPageRoute.name,
            path: '/my/want/launch', guards: [authGuard]),
        _i56.RouteConfig(WantLogPageRoute.name,
            path: '/my/want/log', guards: [authGuard]),
        _i56.RouteConfig(IdentificationPageRoute.name,
            path: '/settings/identification', guards: [authGuard]),
        _i56.RouteConfig(SteamSettingPageRoute.name,
            path: '/settings/steam', guards: [authGuard]),
        _i56.RouteConfig(TradeURLPageRoute.name,
            path: '/settings/steam/url', guards: [authGuard]),
        _i56.RouteConfig(ApiKeyPageRoute.name,
            path: '/settings/steam/api', guards: [authGuard]),
        _i56.RouteConfig(StoreSettingPageRoute.name,
            path: '/settings/store', guards: [authGuard]),
        _i56.RouteConfig(SystemSettingPageRoute.name,
            path: '/my/settings', guards: [authGuard]),
        _i56.RouteConfig(MsgSettingPageRoute.name,
            path: '/settings/msg', guards: [authGuard]),
        _i56.RouteConfig(SafePageRoute.name,
            path: '/settings/safe', guards: [authGuard]),
        _i56.RouteConfig(WechatPageRoute.name,
            path: '/settings/wechat', guards: [authGuard]),
        _i56.RouteConfig(SellerPageRoute.name,
            path: '/settings/seller', guards: [authGuard]),
        _i56.RouteConfig(VerifyCodePageRoute.name, path: '/verifycode'),
        _i56.RouteConfig(WaitForSendingPageRoute.name, path: 'stocks/waiting'),
        _i56.RouteConfig(PasswordSettingPageRoute.name,
            path: '/passwordSetting'),
        _i56.RouteConfig(SearchIndexPageRoute.name, path: '/searchIndexPage'),
        _i56.RouteConfig(AccountSettingPageRoute.name, path: '/accountSettings')
      ];
}

/// generated route for
/// [_i1.TypeDetailPage]
class TypeDetailPageRoute extends _i56.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({_i57.Key? key, required String shortcutsValue})
      : super(TypeDetailPageRoute.name,
            path: '/typeDetailPage',
            args: TypeDetailPageRouteArgs(
                key: key, shortcutsValue: shortcutsValue));

  static const String name = 'TypeDetailPageRoute';
}

class TypeDetailPageRouteArgs {
  const TypeDetailPageRouteArgs({this.key, required this.shortcutsValue});

  final _i57.Key? key;

  final String shortcutsValue;

  @override
  String toString() {
    return 'TypeDetailPageRouteArgs{key: $key, shortcutsValue: $shortcutsValue}';
  }
}

/// generated route for
/// [_i2.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i56.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(DemoSearchEnterPageRoute.name, path: '/demo/demoSearchEnter');

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i3.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i56.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(DemoSearchKeyWordPageRoute.name, path: '/demo/demoSearchKeyword');

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i4.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i56.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(DemoCustomTabBarPageRoute.name, path: '/demo/demoCustomTabBar');

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i5.AccessoryWidgetsPage]
class AccessoryWidgetsPageRoute extends _i56.PageRouteInfo<void> {
  const AccessoryWidgetsPageRoute()
      : super(AccessoryWidgetsPageRoute.name,
            path: '/demo/accessoryWidgetsPage');

  static const String name = 'AccessoryWidgetsPageRoute';
}

/// generated route for
/// [_i6.AppDialogDemoPage]
class AppDialogDemoPageRoute
    extends _i56.PageRouteInfo<AppDialogDemoPageRouteArgs> {
  AppDialogDemoPageRoute({_i57.Key? key})
      : super(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage',
            args: AppDialogDemoPageRouteArgs(key: key));

  static const String name = 'AppDialogDemoPageRoute';
}

class AppDialogDemoPageRouteArgs {
  const AppDialogDemoPageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'AppDialogDemoPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i7.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i56.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(DemoTabAppBarPageRoute.name, path: '/demo/demoTabAppBarPage');

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i8.DemoNetImagePage]
class DemoNetImagePageRoute extends _i56.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(DemoNetImagePageRoute.name, path: '/demo/demoNetImagePage');

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i9.Login]
class LoginRoute extends _i56.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i57.Key? key, void Function({_i59.Account? user})? onResult})
      : super(LoginRoute.name,
            path: '/login', args: LoginRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.onResult});

  final _i57.Key? key;

  final void Function({_i59.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i10.LoginByPasswordPage]
class LoginByPasswordPageRoute
    extends _i56.PageRouteInfo<LoginByPasswordPageRouteArgs> {
  LoginByPasswordPageRoute(
      {_i57.Key? key, void Function({_i59.Account? user})? onResult})
      : super(LoginByPasswordPageRoute.name,
            path: '/loginByPassword',
            args: LoginByPasswordPageRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginByPasswordPageRoute';
}

class LoginByPasswordPageRouteArgs {
  const LoginByPasswordPageRouteArgs({this.key, this.onResult});

  final _i57.Key? key;

  final void Function({_i59.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginByPasswordPageRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i11.SteamToSellPage]
class SteamToSellPageRoute
    extends _i56.PageRouteInfo<SteamToSellPageRouteArgs> {
  SteamToSellPageRoute({_i57.Key? key, bool enableNavigationBar = false})
      : super(SteamToSellPageRoute.name,
            path: 'stocks/steam',
            args: SteamToSellPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'SteamToSellPageRoute';
}

class SteamToSellPageRouteArgs {
  const SteamToSellPageRouteArgs({this.key, this.enableNavigationBar = false});

  final _i57.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SteamToSellPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i12.ConfirmPricePage]
class ConfirmPricePageRoute
    extends _i56.PageRouteInfo<ConfirmPricePageRouteArgs> {
  ConfirmPricePageRoute(
      {_i57.Key? key,
      required List<_i60.ModifyPriceStockDate> items,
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

  final _i57.Key? key;

  final List<_i60.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ConfirmPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i13.SellingStockPage]
class SellingStockPageRoute
    extends _i56.PageRouteInfo<SellingStockPageRouteArgs> {
  SellingStockPageRoute({_i57.Key? key, bool enableNavigationBar = false})
      : super(SellingStockPageRoute.name,
            path: 'stocks/selling',
            args: SellingStockPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'SellingStockPageRoute';
}

class SellingStockPageRouteArgs {
  const SellingStockPageRouteArgs({this.key, this.enableNavigationBar = false});

  final _i57.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SellingStockPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i14.StocksManagerPage]
class StocksManagerPageRoute
    extends _i56.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute(
      {_i57.Key? key,
      _i14.StocksManagerPageTab defaultTab = _i14.StocksManagerPageTab.selling})
      : super(StocksManagerPageRoute.name,
            path: 'stocks/manager',
            args: StocksManagerPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs(
      {this.key, this.defaultTab = _i14.StocksManagerPageTab.selling});

  final _i57.Key? key;

  final _i14.StocksManagerPageTab defaultTab;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i15.ModifyPricePage]
class ModifyPricePageRoute
    extends _i56.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute(
      {_i57.Key? key,
      required List<_i60.ModifyPriceStockDate> items,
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

  final _i57.Key? key;

  final List<_i60.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i16.AppMain]
class AppMainRoute extends _i56.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i57.Key? key, dynamic params})
      : super(AppMainRoute.name,
            path: '/appMain', args: AppMainRouteArgs(key: key, params: params));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'AppMainRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i17.WebViewPage]
class WebViewPageRoute extends _i56.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? title, required String? url, _i57.Key? key})
      : super(WebViewPageRoute.name,
            path: '/webView',
            args: WebViewPageRouteArgs(title: title, url: url, key: key),
            rawQueryParams: {'title': title, 'url': url});

  static const String name = 'WebViewPageRoute';
}

class WebViewPageRouteArgs {
  const WebViewPageRouteArgs(
      {required this.title, required this.url, this.key});

  final String? title;

  final String? url;

  final _i57.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{title: $title, url: $url, key: $key}';
  }
}

/// generated route for
/// [_i18.SplashPage]
class SplashPageRoute extends _i56.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({_i57.Key? key})
      : super(SplashPageRoute.name,
            path: '/splashPage', args: SplashPageRouteArgs(key: key));

  static const String name = 'SplashPageRoute';
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'SplashPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i19.AboutPage]
class AboutPageRoute extends _i56.PageRouteInfo<AboutPageRouteArgs> {
  AboutPageRoute({_i57.Key? key})
      : super(AboutPageRoute.name,
            path: '/myself/settings/about', args: AboutPageRouteArgs(key: key));

  static const String name = 'AboutPageRoute';
}

class AboutPageRouteArgs {
  const AboutPageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'AboutPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i20.HelpCenter]
class HelpCenterRoute extends _i56.PageRouteInfo<HelpCenterRouteArgs> {
  HelpCenterRoute({_i57.Key? key})
      : super(HelpCenterRoute.name,
            path: '/help', args: HelpCenterRouteArgs(key: key));

  static const String name = 'HelpCenterRoute';
}

class HelpCenterRouteArgs {
  const HelpCenterRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'HelpCenterRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i21.HelpDetail]
class HelpDetailRoute extends _i56.PageRouteInfo<HelpDetailRouteArgs> {
  HelpDetailRoute({_i57.Key? key, required int idx})
      : super(HelpDetailRoute.name,
            path: '/help/detail',
            args: HelpDetailRouteArgs(key: key, idx: idx));

  static const String name = 'HelpDetailRoute';
}

class HelpDetailRouteArgs {
  const HelpDetailRouteArgs({this.key, required this.idx});

  final _i57.Key? key;

  final int idx;

  @override
  String toString() {
    return 'HelpDetailRouteArgs{key: $key, idx: $idx}';
  }
}

/// generated route for
/// [_i22.Myself]
class MyselfRoute extends _i56.PageRouteInfo<MyselfRouteArgs> {
  MyselfRoute({_i57.Key? key})
      : super(MyselfRoute.name,
            path: '/myself', args: MyselfRouteArgs(key: key));

  static const String name = 'MyselfRoute';
}

class MyselfRouteArgs {
  const MyselfRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'MyselfRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i23.WalletPage]
class WalletPageRoute extends _i56.PageRouteInfo<WalletPageRouteArgs> {
  WalletPageRoute({_i57.Key? key, dynamic params})
      : super(WalletPageRoute.name,
            path: '/my/wallet',
            args: WalletPageRouteArgs(key: key, params: params));

  static const String name = 'WalletPageRoute';
}

class WalletPageRouteArgs {
  const WalletPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WalletPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i24.JewelryDetails]
class JewelryDetailsRoute extends _i56.PageRouteInfo<JewelryDetailsRouteArgs> {
  JewelryDetailsRoute(
      {_i57.Key? key,
      required int itemId,
      required String name,
      required String marketHashName})
      : super(JewelryDetailsRoute.name,
            path: '/jewelryDetails/jewelryDetails',
            args: JewelryDetailsRouteArgs(
                key: key,
                itemId: itemId,
                name: name,
                marketHashName: marketHashName));

  static const String name = 'JewelryDetailsRoute';
}

class JewelryDetailsRouteArgs {
  const JewelryDetailsRouteArgs(
      {this.key,
      required this.itemId,
      required this.name,
      required this.marketHashName});

  final _i57.Key? key;

  final int itemId;

  final String name;

  final String marketHashName;

  @override
  String toString() {
    return 'JewelryDetailsRouteArgs{key: $key, itemId: $itemId, name: $name, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i25.Drderby]
class DrderbyRoute extends _i56.PageRouteInfo<DrderbyRouteArgs> {
  DrderbyRoute({_i57.Key? key, required int itemId})
      : super(DrderbyRoute.name,
            path: '/orderby/index',
            args: DrderbyRouteArgs(key: key, itemId: itemId));

  static const String name = 'DrderbyRoute';
}

class DrderbyRouteArgs {
  const DrderbyRouteArgs({this.key, required this.itemId});

  final _i57.Key? key;

  final int itemId;

  @override
  String toString() {
    return 'DrderbyRouteArgs{key: $key, itemId: $itemId}';
  }
}

/// generated route for
/// [_i26.WalletChargeLogPage]
class WalletChargeLogPageRoute extends _i56.PageRouteInfo<void> {
  const WalletChargeLogPageRoute()
      : super(WalletChargeLogPageRoute.name, path: '/my/wallet/charge');

  static const String name = 'WalletChargeLogPageRoute';
}

/// generated route for
/// [_i27.CollectionPage]
class CollectionPageRoute extends _i56.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute(
      {_i57.Key? key, required _i27.CollectionType collectionType})
      : super(CollectionPageRoute.name,
            path: '/my/follow',
            args: CollectionPageRouteArgs(
                key: key, collectionType: collectionType));

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({this.key, required this.collectionType});

  final _i57.Key? key;

  final _i27.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i28.MessagesPage]
class MessagesPageRoute extends _i56.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i57.Key? key, dynamic params})
      : super(MessagesPageRoute.name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, params: params));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i29.BuyPayPage]
class BuyPayPageRoute extends _i56.PageRouteInfo<BuyPayPageRouteArgs> {
  BuyPayPageRoute({_i57.Key? key, dynamic params})
      : super(BuyPayPageRoute.name,
            path: '/my/buy/pay',
            args: BuyPayPageRouteArgs(key: key, params: params));

  static const String name = 'BuyPayPageRoute';
}

class BuyPayPageRouteArgs {
  const BuyPayPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyPayPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i30.BuyOfferPage]
class BuyOfferPageRoute extends _i56.PageRouteInfo<BuyOfferPageRouteArgs> {
  BuyOfferPageRoute({_i57.Key? key, dynamic params})
      : super(BuyOfferPageRoute.name,
            path: '/my/buy/offer',
            args: BuyOfferPageRouteArgs(key: key, params: params));

  static const String name = 'BuyOfferPageRoute';
}

class BuyOfferPageRouteArgs {
  const BuyOfferPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyOfferPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i31.BuyLogPage]
class BuyLogPageRoute extends _i56.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute({_i57.Key? key, dynamic params})
      : super(BuyLogPageRoute.name,
            path: '/my/buy/log',
            args: BuyLogPageRouteArgs(key: key, params: params));

  static const String name = 'BuyLogPageRoute';
}

class BuyLogPageRouteArgs {
  const BuyLogPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i32.SellsPage]
class SellsPageRoute extends _i56.PageRouteInfo<SellsPageRouteArgs> {
  SellsPageRoute({_i57.Key? key, dynamic params})
      : super(SellsPageRoute.name,
            path: '/my/sells',
            args: SellsPageRouteArgs(key: key, params: params));

  static const String name = 'SellsPageRoute';
}

class SellsPageRouteArgs {
  const SellsPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellsPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i33.SellSendingPage]
class SellSendingPageRoute
    extends _i56.PageRouteInfo<SellSendingPageRouteArgs> {
  SellSendingPageRoute({_i57.Key? key, dynamic params})
      : super(SellSendingPageRoute.name,
            path: '/my/sell/sending',
            args: SellSendingPageRouteArgs(key: key, params: params));

  static const String name = 'SellSendingPageRoute';
}

class SellSendingPageRouteArgs {
  const SellSendingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellSendingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i34.SellingPage]
class SellingPageRoute extends _i56.PageRouteInfo<SellingPageRouteArgs> {
  SellingPageRoute({_i57.Key? key, dynamic params})
      : super(SellingPageRoute.name,
            path: '/my/sell/ing',
            args: SellingPageRouteArgs(key: key, params: params));

  static const String name = 'SellingPageRoute';
}

class SellingPageRouteArgs {
  const SellingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i35.SellLogPage]
class SellLogPageRoute extends _i56.PageRouteInfo<SellLogPageRouteArgs> {
  SellLogPageRoute({_i57.Key? key, dynamic params})
      : super(SellLogPageRoute.name,
            path: '/my/sell/log',
            args: SellLogPageRouteArgs(key: key, params: params));

  static const String name = 'SellLogPageRoute';
}

class SellLogPageRouteArgs {
  const SellLogPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i36.WantTabsPage]
class WantTabsPageRoute extends _i56.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute({_i57.Key? key, required int tabIndex, dynamic params})
      : super(WantTabsPageRoute.name,
            path: '/my/want/tabs',
            args: WantTabsPageRouteArgs(
                key: key, tabIndex: tabIndex, params: params));

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs({this.key, required this.tabIndex, this.params});

  final _i57.Key? key;

  final int tabIndex;

  final dynamic params;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, tabIndex: $tabIndex, params: $params}';
  }
}

/// generated route for
/// [_i37.WantRecvPage]
class WantRecvPageRoute extends _i56.PageRouteInfo<WantRecvPageRouteArgs> {
  WantRecvPageRoute({_i57.Key? key, dynamic params})
      : super(WantRecvPageRoute.name,
            path: '/my/want/recv',
            args: WantRecvPageRouteArgs(key: key, params: params));

  static const String name = 'WantRecvPageRoute';
}

class WantRecvPageRouteArgs {
  const WantRecvPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantRecvPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i38.WantingPage]
class WantingPageRoute extends _i56.PageRouteInfo<WantingPageRouteArgs> {
  WantingPageRoute({_i57.Key? key, dynamic params})
      : super(WantingPageRoute.name,
            path: '/my/want/ing',
            args: WantingPageRouteArgs(key: key, params: params));

  static const String name = 'WantingPageRoute';
}

class WantingPageRouteArgs {
  const WantingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i39.WantLaunchPage]
class WantLaunchPageRoute extends _i56.PageRouteInfo<WantLaunchPageRouteArgs> {
  WantLaunchPageRoute({_i57.Key? key, dynamic params})
      : super(WantLaunchPageRoute.name,
            path: '/my/want/launch',
            args: WantLaunchPageRouteArgs(key: key, params: params));

  static const String name = 'WantLaunchPageRoute';
}

class WantLaunchPageRouteArgs {
  const WantLaunchPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLaunchPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i40.WantLogPage]
class WantLogPageRoute extends _i56.PageRouteInfo<WantLogPageRouteArgs> {
  WantLogPageRoute({_i57.Key? key, dynamic params})
      : super(WantLogPageRoute.name,
            path: '/my/want/log',
            args: WantLogPageRouteArgs(key: key, params: params));

  static const String name = 'WantLogPageRoute';
}

class WantLogPageRouteArgs {
  const WantLogPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i41.IdentificationPage]
class IdentificationPageRoute
    extends _i56.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i57.Key? key, dynamic params})
      : super(IdentificationPageRoute.name,
            path: '/settings/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i42.SteamSettingPage]
class SteamSettingPageRoute
    extends _i56.PageRouteInfo<SteamSettingPageRouteArgs> {
  SteamSettingPageRoute({_i57.Key? key, dynamic params})
      : super(SteamSettingPageRoute.name,
            path: '/settings/steam',
            args: SteamSettingPageRouteArgs(key: key, params: params));

  static const String name = 'SteamSettingPageRoute';
}

class SteamSettingPageRouteArgs {
  const SteamSettingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i43.TradeURLPage]
class TradeURLPageRoute extends _i56.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({required String? url, _i57.Key? key, dynamic params})
      : super(TradeURLPageRoute.name,
            path: '/settings/steam/url',
            args: TradeURLPageRouteArgs(url: url, key: key, params: params),
            rawQueryParams: {'url': url});

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({required this.url, this.key, this.params});

  final String? url;

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i44.ApiKeyPage]
class ApiKeyPageRoute extends _i56.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({_i57.Key? key, dynamic params})
      : super(ApiKeyPageRoute.name,
            path: '/settings/steam/api',
            args: ApiKeyPageRouteArgs(key: key, params: params));

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i45.StoreSettingPage]
class StoreSettingPageRoute
    extends _i56.PageRouteInfo<StoreSettingPageRouteArgs> {
  StoreSettingPageRoute({_i57.Key? key, dynamic params})
      : super(StoreSettingPageRoute.name,
            path: '/settings/store',
            args: StoreSettingPageRouteArgs(key: key, params: params));

  static const String name = 'StoreSettingPageRoute';
}

class StoreSettingPageRouteArgs {
  const StoreSettingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'StoreSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i46.SystemSettingPage]
class SystemSettingPageRoute
    extends _i56.PageRouteInfo<SystemSettingPageRouteArgs> {
  SystemSettingPageRoute({_i57.Key? key})
      : super(SystemSettingPageRoute.name,
            path: '/my/settings', args: SystemSettingPageRouteArgs(key: key));

  static const String name = 'SystemSettingPageRoute';
}

class SystemSettingPageRouteArgs {
  const SystemSettingPageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'SystemSettingPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i47.MsgSettingPage]
class MsgSettingPageRoute extends _i56.PageRouteInfo<MsgSettingPageRouteArgs> {
  MsgSettingPageRoute({_i57.Key? key, dynamic params})
      : super(MsgSettingPageRoute.name,
            path: '/settings/msg',
            args: MsgSettingPageRouteArgs(key: key, params: params));

  static const String name = 'MsgSettingPageRoute';
}

class MsgSettingPageRouteArgs {
  const MsgSettingPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MsgSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i48.SafePage]
class SafePageRoute extends _i56.PageRouteInfo<SafePageRouteArgs> {
  SafePageRoute({_i57.Key? key})
      : super(SafePageRoute.name,
            path: '/settings/safe', args: SafePageRouteArgs(key: key));

  static const String name = 'SafePageRoute';
}

class SafePageRouteArgs {
  const SafePageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'SafePageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i49.WechatPage]
class WechatPageRoute extends _i56.PageRouteInfo<WechatPageRouteArgs> {
  WechatPageRoute({_i57.Key? key, dynamic params})
      : super(WechatPageRoute.name,
            path: '/settings/wechat',
            args: WechatPageRouteArgs(key: key, params: params));

  static const String name = 'WechatPageRoute';
}

class WechatPageRouteArgs {
  const WechatPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WechatPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i50.SellerPage]
class SellerPageRoute extends _i56.PageRouteInfo<SellerPageRouteArgs> {
  SellerPageRoute({_i57.Key? key, dynamic params})
      : super(SellerPageRoute.name,
            path: '/settings/seller',
            args: SellerPageRouteArgs(key: key, params: params));

  static const String name = 'SellerPageRoute';
}

class SellerPageRouteArgs {
  const SellerPageRouteArgs({this.key, this.params});

  final _i57.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellerPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i51.VerifyCodePage]
class VerifyCodePageRoute extends _i56.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute(
      {_i57.Key? key,
      required String phoneNumber,
      void Function({_i59.Account? user})? onResult})
      : super(VerifyCodePageRoute.name,
            path: '/verifycode',
            args: VerifyCodePageRouteArgs(
                key: key, phoneNumber: phoneNumber, onResult: onResult));

  static const String name = 'VerifyCodePageRoute';
}

class VerifyCodePageRouteArgs {
  const VerifyCodePageRouteArgs(
      {this.key, required this.phoneNumber, this.onResult});

  final _i57.Key? key;

  final String phoneNumber;

  final void Function({_i59.Account? user})? onResult;

  @override
  String toString() {
    return 'VerifyCodePageRouteArgs{key: $key, phoneNumber: $phoneNumber, onResult: $onResult}';
  }
}

/// generated route for
/// [_i52.WaitForSendingPage]
class WaitForSendingPageRoute
    extends _i56.PageRouteInfo<WaitForSendingPageRouteArgs> {
  WaitForSendingPageRoute({_i57.Key? key, bool enableNavigationBar = false})
      : super(WaitForSendingPageRoute.name,
            path: 'stocks/waiting',
            args: WaitForSendingPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'WaitForSendingPageRoute';
}

class WaitForSendingPageRouteArgs {
  const WaitForSendingPageRouteArgs(
      {this.key, this.enableNavigationBar = false});

  final _i57.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'WaitForSendingPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i53.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i56.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute(
      {_i57.Key? key, dynamic phoneNumber, dynamic loginToken})
      : super(PasswordSettingPageRoute.name,
            path: '/passwordSetting',
            args: PasswordSettingPageRouteArgs(
                key: key, phoneNumber: phoneNumber, loginToken: loginToken));

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs(
      {this.key, this.phoneNumber, this.loginToken});

  final _i57.Key? key;

  final dynamic phoneNumber;

  final dynamic loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i54.SearchIndexPage]
class SearchIndexPageRoute
    extends _i56.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({_i57.Key? key, bool? getKeyWorkResult})
      : super(SearchIndexPageRoute.name,
            path: '/searchIndexPage',
            args: SearchIndexPageRouteArgs(
                key: key, getKeyWorkResult: getKeyWorkResult));

  static const String name = 'SearchIndexPageRoute';
}

class SearchIndexPageRouteArgs {
  const SearchIndexPageRouteArgs({this.key, this.getKeyWorkResult});

  final _i57.Key? key;

  final bool? getKeyWorkResult;

  @override
  String toString() {
    return 'SearchIndexPageRouteArgs{key: $key, getKeyWorkResult: $getKeyWorkResult}';
  }
}

/// generated route for
/// [_i55.AccountSettingPage]
class AccountSettingPageRoute
    extends _i56.PageRouteInfo<AccountSettingPageRouteArgs> {
  AccountSettingPageRoute({_i57.Key? key})
      : super(AccountSettingPageRoute.name,
            path: '/accountSettings',
            args: AccountSettingPageRouteArgs(key: key));

  static const String name = 'AccountSettingPageRoute';
}

class AccountSettingPageRouteArgs {
  const AccountSettingPageRouteArgs({this.key});

  final _i57.Key? key;

  @override
  String toString() {
    return 'AccountSettingPageRouteArgs{key: $key}';
  }
}
