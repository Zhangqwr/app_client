// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i74;
import 'package:flutter/material.dart' as _i75;
import 'package:openapi/openapi.dart' as _i77;
import 'package:webview_flutter/webview_flutter.dart' as _i80;

import '../pages/app_main/root_tabs_page.dart' as _i1;
import '../pages/browser/browser_page.dart' as _i69;
import '../pages/browser/listeners/browser_listener.dart' as _i82;
import '../pages/demo/demo_custom_tab_bar.dart' as _i7;
import '../pages/demo/demo_intl_page.dart' as _i14;
import '../pages/demo/demo_netimage.dart' as _i10;
import '../pages/demo/demo_placeholder_page.dart' as _i15;
import '../pages/demo/demo_screen_rotate.dart' as _i11;
import '../pages/demo/demo_search_enter_page.dart' as _i5;
import '../pages/demo/demo_search_keyword_page.dart' as _i6;
import '../pages/demo/demo_show_gif_page.dart' as _i12;
import '../pages/demo/demo_sliver_appbar_page.dart' as _i13;
import '../pages/demo/demo_tab_app_bar_page.dart' as _i9;
import '../pages/help/help_center.dart' as _i46;
import '../pages/help/help_detail.dart' as _i47;
import '../pages/home/home.dart' as _i70;
import '../pages/level_details/accessory_category_detail_page.dart' as _i3;
import '../pages/level_details/accessory_detail_page.dart' as _i4;
import '../pages/login/guide_one.dart' as _i49;
import '../pages/login/guide_two.dart' as _i50;
import '../pages/login/login.dart' as _i17;
import '../pages/login/login_by_password.dart' as _i18;
import '../pages/login/password_setting.dart' as _i66;
import '../pages/login/sign_up.dart' as _i48;
import '../pages/login/steam_info.dart' as _i51;
import '../pages/login/verify_code.dart' as _i65;
import '../pages/market/shopping_mall.dart' as _i71;
import '../pages/market/type_detail_page.dart' as _i2;
import '../pages/myself/buy_pay.dart' as _i55;
import '../pages/myself/collection_page.dart' as _i53;
import '../pages/myself/messages.dart' as _i54;
import '../pages/myself/myself.dart' as _i73;
import '../pages/myself/purchase_record/buy_log.dart' as _i56;
import '../pages/myself/quotation_assistant/transaction_quotation_assistant.dart'
    as _i19;
import '../pages/myself/setting_push.dart' as _i34;
import '../pages/order/detail/order_detail_page.dart' as _i31;
import '../pages/order/list/buy_order_page.dart' as _i25;
import '../pages/order/list/buy_order_waiting_pay_page.dart' as _i26;
import '../pages/order/list/buy_order_waiting_receive_page.dart' as _i27;
import '../pages/order/list/buy_order_waiting_send_trade_page.dart' as _i28;
import '../pages/order/list/sell_order_page.dart' as _i29;
import '../pages/order/list/sell_order_waiting_deliver_page.dart' as _i30;
import '../pages/order/order_status_enum.dart' as _i81;
import '../pages/search/search_index_page.dart' as _i67;
import '../pages/settings/about.dart' as _i35;
import '../pages/settings/account_setting.dart' as _i33;
import '../pages/settings/api_key.dart' as _i62;
import '../pages/settings/bind_phone.dart' as _i36;
import '../pages/settings/change_nickname.dart' as _i68;
import '../pages/settings/identification.dart' as _i60;
import '../pages/settings/language_setting.dart' as _i37;
import '../pages/settings/msg_setting.dart' as _i63;
import '../pages/settings/safe_setting.dart' as _i64;
import '../pages/settings/steam_setting.dart' as _i38;
import '../pages/settings/system_setting.dart' as _i32;
import '../pages/settings/trade_url.dart' as _i61;
import '../pages/shop/shop_setting.dart' as _i24;
import '../pages/splash/splash_page.dart' as _i45;
import '../pages/stocks/confirm_price.dart' as _i21;
import '../pages/stocks/modify_price.dart' as _i23;
import '../pages/stocks/selling_stocks.dart' as _i22;
import '../pages/stocks/steam_to_sell.dart' as _i20;
import '../pages/stocks/stocks_manager.dart' as _i72;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i78;
import '../pages/wallet/recharge_log_page.dart' as _i41;
import '../pages/wallet/wallet.dart' as _i39;
import '../pages/wallet/wallet_flow_log.dart' as _i40;
import '../pages/wallet/withdraw_log_page.dart' as _i42;
import '../pages/want/want_accessory_picker_page.dart' as _i58;
import '../pages/want/want_creation_page.dart' as _i52;
import '../pages/want/want_detail.dart' as _i59;
import '../pages/want/want_tabs.dart' as _i57;
import '../utils/tool/event_tracker_page_name.dart' as _i79;
import '../widgets/async/demo.dart' as _i16;
import '../widgets/dialog/demo.dart' as _i8;
import '../widgets/invisible_webview_page.dart' as _i44;
import '../widgets/webview_page.dart' as _i43;
import 'auth_route_guard.dart' as _i76;

class AppRouter extends _i74.RootStackRouter {
  AppRouter(
      {_i75.GlobalKey<_i75.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i76.AuthGuard authGuard;

  @override
  final Map<String, _i74.PageFactory> pagesMap = {
    RootTabsPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i1.RootTabsPage());
    },
    TypeDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<TypeDetailPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i2.TypeDetailPage(
              key: args.key, shortcutsValue: args.shortcutsValue));
    },
    AccessoryCategoryDetailPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<AccessoryCategoryDetailPageRouteArgs>(
          orElse: () => AccessoryCategoryDetailPageRouteArgs(
              marketHashName: queryParams.optString('name')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i3.AccessoryCategoryDetailPage(
              key: args.key, marketHashName: args.marketHashName));
    },
    SecondaryDetailsRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SecondaryDetailsRouteArgs>(
          orElse: () => SecondaryDetailsRouteArgs(
              appAsset: queryParams.optString('appAsset'),
              steamAppAsset: queryParams.optString('steamAppAsset')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i4.SecondaryDetails(
              key: args.key,
              appAsset: args.appAsset,
              steamAppAsset: args.steamAppAsset,
              fromMarket: args.fromMarket));
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i5.DemoSearchEnterPage());
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.DemoSearchKeyWordPage());
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.DemoCustomTabBarPage());
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i8.AppDialogDemoPage(key: args.key));
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i9.DemoTabAppBarPage());
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i10.DemoNetImagePage());
    },
    DemoScreenRotateRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i11.DemoScreenRotate());
    },
    DemoShowGifPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i12.DemoShowGifPage());
    },
    DemoSliverAppBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i13.DemoSliverAppBarPage());
    },
    DemoIntlPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i14.DemoIntlPage());
    },
    DemoPlaceholderPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i15.DemoPlaceholderPage());
    },
    AsyncWidgetDemoPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i16.AsyncWidgetDemoPage());
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.Login(key: args.key, onResult: args.onResult));
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i18.LoginByPasswordPage(key: args.key, onResult: args.onResult));
    },
    TransactionQuotationAssistantPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i19.TransactionQuotationAssistantPage());
    },
    SteamToSellPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i20.SteamToSellPage());
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i21.ConfirmPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i22.SellingStockPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i23.ModifyPricePage(key: args.key, items: args.items));
    },
    ShopSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<ShopSettingPageRouteArgs>(
          orElse: () => const ShopSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i24.ShopSettingPage(key: args.key, fromPage: args.fromPage));
    },
    BuyOrderPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i25.BuyOrderPage());
    },
    BuyOrderWaitingPayPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i26.BuyOrderWaitingPayPage());
    },
    BuyOrderWaitingReceivePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i27.BuyOrderWaitingReceivePage());
    },
    BuyOrderWaitingSendTradePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i28.BuyOrderWaitingSendTradePage());
    },
    SellOrderPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i29.SellOrderPage());
    },
    SellOrderWaitingDeliverPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: const _i30.SellOrderWaitingDeliverPage());
    },
    OrderDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<OrderDetailPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i31.OrderDetailPage(
              key: args.key, orderId: args.orderId, pageFrom: args.pageFrom));
    },
    SystemSettingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i32.SystemSettingPage());
    },
    AccountSettingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i33.AccountSettingPage());
    },
    SettingPushPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i34.SettingPushPage());
    },
    AboutPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i35.AboutPage());
    },
    BindPhonePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i36.BindPhonePage());
    },
    LanguageSettingRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i37.LanguageSetting());
    },
    SteamSettingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i38.SteamSettingPage());
    },
    WalletPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i39.WalletPage());
    },
    WalletFlowLogPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i40.WalletFlowLogPage());
    },
    RechargeLogPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i41.RechargeLogPage());
    },
    WithdrawLogPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i42.WithdrawLogPage());
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url'),
              initialCookies: queryParams.get('initialCookies')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i43.WebViewPage(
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
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i44.InvisibleWebViewPage(
              args.token, args.title, args.url, args.initialCookies,
              key: args.key));
    },
    SplashPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i45.SplashPage());
    },
    HelpCenterRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i46.HelpCenter());
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i47.HelpDetail(key: args.key, idx: args.idx));
    },
    SignUpPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SignUpPageRouteArgs>(
          orElse: () =>
              SignUpPageRouteArgs(accountInfo: queryParams.get('accountInfo')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i48.SignUpPage(args.accountInfo, key: args.key));
    },
    GuideOnePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i49.GuideOnePage());
    },
    GuideTwoPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i50.GuideTwoPage());
    },
    SteamInfoPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SteamInfoPageRouteArgs>(
          orElse: () => SteamInfoPageRouteArgs(
              accountInfo: queryParams.get('accountInfo')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i51.SteamInfoPage(args.accountInfo, key: args.key));
    },
    WantCreationPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantCreationPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i52.WantCreationPage(
              key: args.key, marketHashName: args.marketHashName));
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i53.CollectionPage(
              key: args.key, collectionType: args.collectionType));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i54.MessagesPage(key: args.key, messageType: args.messageType));
    },
    BuyPayPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i55.BuyPayPage());
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i56.BuyLogPage(
              key: args.key,
              orderBySell: args.orderBySell,
              orderFilterType: args.orderFilterType,
              enableNavigationBar: args.enableNavigationBar));
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>(
          orElse: () => const WantTabsPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i57.WantTabsPage(key: args.key, defaultTab: args.defaultTab));
    },
    WantAccessoryPickerPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i58.WantAccessoryPickerPage());
    },
    WantDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WantDetailRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i59.WantDetail(
              key: args.key, item: args.item, pageFrom: args.pageFrom));
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i60.IdentificationPage(key: args.key, params: args.params));
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i61.TradeURLPage(args.url, key: args.key));
    },
    ApiKeyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () =>
              ApiKeyPageRouteArgs(apiKey: queryParams.optString('api_key')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i62.ApiKeyPage(args.apiKey, key: args.key));
    },
    MsgSettingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i63.MsgSettingPage());
    },
    SafePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i64.SafePage());
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i65.VerifyCodePage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              onResult: args.onResult));
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i66.PasswordSettingPage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              loginToken: args.loginToken));
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i74.MaterialPageX<String>(
          routeData: routeData,
          child: _i67.SearchIndexPage(
              key: args.key, getKeyWorkResult: args.getKeyWorkResult));
    },
    ChangeNickNamePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i68.ChangeNickNamePage());
    },
    BrowserWidgetRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<BrowserWidgetRouteArgs>(
          orElse: () =>
              BrowserWidgetRouteArgs(url: pathParams.getString('url')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i69.BrowserWidget(
              key: args.key,
              url: args.url,
              title: args.title,
              useDocumentTitle: args.useDocumentTitle,
              listener: args.listener));
    },
    HomePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i70.HomePage());
    },
    ShoppingMallRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i71.ShoppingMall());
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i72.StocksManagerPage(
              key: args.key,
              defaultTab: args.defaultTab,
              asRootPage: args.asRootPage));
    },
    MyselfRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i73.Myself());
    }
  };

  @override
  List<_i74.RouteConfig> get routes => [
        _i74.RouteConfig(RootTabsPageRoute.name, path: '/', children: [
          _i74.RouteConfig(HomePageRoute.name,
              path: 'root-tabs-home', parent: RootTabsPageRoute.name),
          _i74.RouteConfig(ShoppingMallRoute.name,
              path: 'root-tabs-mall', parent: RootTabsPageRoute.name),
          _i74.RouteConfig(StocksManagerPageRoute.name,
              path: 'root-tabs-inventory',
              parent: RootTabsPageRoute.name,
              usesPathAsKey: true,
              guards: [authGuard]),
          _i74.RouteConfig(MyselfRoute.name,
              path: 'root-tabs-myself', parent: RootTabsPageRoute.name)
        ]),
        _i74.RouteConfig(TypeDetailPageRoute.name,
            path: '/market/type_detail', guards: [authGuard]),
        _i74.RouteConfig(AccessoryCategoryDetailPageRoute.name,
            path: '/market/spu/page'),
        _i74.RouteConfig(SecondaryDetailsRoute.name,
            path: '/market/sku/page', guards: [authGuard]),
        _i74.RouteConfig(DemoSearchEnterPageRoute.name,
            path: '/demo/demoSearchEnter'),
        _i74.RouteConfig(DemoSearchKeyWordPageRoute.name,
            path: '/demo/demoSearchKeyword'),
        _i74.RouteConfig(DemoCustomTabBarPageRoute.name,
            path: '/demo/demoCustomTabBar'),
        _i74.RouteConfig(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage'),
        _i74.RouteConfig(DemoTabAppBarPageRoute.name,
            path: '/demo/demoTabAppBarPage'),
        _i74.RouteConfig(DemoNetImagePageRoute.name,
            path: '/demo/demoNetImagePage'),
        _i74.RouteConfig(DemoScreenRotateRoute.name,
            path: '/demo/demoScreenRotate'),
        _i74.RouteConfig(DemoShowGifPageRoute.name,
            path: '/demo/demoShowGifPage'),
        _i74.RouteConfig(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage'),
        _i74.RouteConfig(DemoIntlPageRoute.name, path: '/demo/demoIntlPage'),
        _i74.RouteConfig(DemoPlaceholderPageRoute.name,
            path: '/demo/demoPlaceholderPage'),
        _i74.RouteConfig(AsyncWidgetDemoPageRoute.name, path: 'demos/async'),
        _i74.RouteConfig(LoginRoute.name, path: '/login'),
        _i74.RouteConfig(LoginByPasswordPageRoute.name,
            path: '/loginByPassword'),
        _i74.RouteConfig(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant', guards: [authGuard]),
        _i74.RouteConfig(SteamToSellPageRoute.name,
            path: 'stocks/steam', guards: [authGuard]),
        _i74.RouteConfig(ConfirmPricePageRoute.name,
            path: 'stocks/steam/sell/confirm', guards: [authGuard]),
        _i74.RouteConfig(SellingStockPageRoute.name,
            path: 'stocks/selling', guards: [authGuard]),
        _i74.RouteConfig(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify', guards: [authGuard]),
        _i74.RouteConfig(ShopSettingPageRoute.name,
            path: 'shop/setting', guards: [authGuard]),
        _i74.RouteConfig(BuyOrderPageRoute.name,
            path: 'orders/buy', guards: [authGuard]),
        _i74.RouteConfig(BuyOrderWaitingPayPageRoute.name,
            path: 'orders/buy/waiting_pay', guards: [authGuard]),
        _i74.RouteConfig(BuyOrderWaitingReceivePageRoute.name,
            path: 'orders/buy/waiting_receive', guards: [authGuard]),
        _i74.RouteConfig(BuyOrderWaitingSendTradePageRoute.name,
            path: 'orders/buy/waiting_send_trade', guards: [authGuard]),
        _i74.RouteConfig(SellOrderPageRoute.name,
            path: 'orders/sell', guards: [authGuard]),
        _i74.RouteConfig(SellOrderWaitingDeliverPageRoute.name,
            path: 'orders/sell/waiting_deliver', guards: [authGuard]),
        _i74.RouteConfig(OrderDetailPageRoute.name,
            path: 'orders/:id', guards: [authGuard]),
        _i74.RouteConfig(SystemSettingPageRoute.name,
            path: '/setting', guards: [authGuard]),
        _i74.RouteConfig(AccountSettingPageRoute.name,
            path: '/setting/account', guards: [authGuard]),
        _i74.RouteConfig(SettingPushPageRoute.name,
            path: '/setting/push', guards: [authGuard]),
        _i74.RouteConfig(AboutPageRoute.name, path: '/setting/about'),
        _i74.RouteConfig(BindPhonePageRoute.name,
            path: '/setting/bind_phone', guards: [authGuard]),
        _i74.RouteConfig(LanguageSettingRoute.name,
            path: '/setting/language', guards: [authGuard]),
        _i74.RouteConfig(SteamSettingPageRoute.name,
            path: '/setting/steam', guards: [authGuard]),
        _i74.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i74.RouteConfig(WalletFlowLogPageRoute.name,
            path: '/my/wallet/flow', guards: [authGuard]),
        _i74.RouteConfig(RechargeLogPageRoute.name,
            path: '/my/wallet/charge', guards: [authGuard]),
        _i74.RouteConfig(WithdrawLogPageRoute.name,
            path: '/wallet/withdraw/log', guards: [authGuard]),
        _i74.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i74.RouteConfig(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView'),
        _i74.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i74.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i74.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i74.RouteConfig(SignUpPageRoute.name, path: '/signup'),
        _i74.RouteConfig(GuideOnePageRoute.name,
            path: '/guide/transaction/first'),
        _i74.RouteConfig(GuideTwoPageRoute.name,
            path: '/guide/transaction/second'),
        _i74.RouteConfig(SteamInfoPageRoute.name,
            path: '/register/steam_config', guards: [authGuard]),
        _i74.RouteConfig(WantCreationPageRoute.name,
            path: '/want/launch', guards: [authGuard]),
        _i74.RouteConfig(CollectionPageRoute.name,
            path: '/my/follow', guards: [authGuard]),
        _i74.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i74.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i74.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i74.RouteConfig(WantTabsPageRoute.name,
            path: '/my/want/tabs', guards: [authGuard]),
        _i74.RouteConfig(WantAccessoryPickerPageRoute.name,
            path: '/my/want/receive', guards: [authGuard]),
        _i74.RouteConfig(WantDetailRoute.name,
            path: '/want/detail', guards: [authGuard]),
        _i74.RouteConfig(IdentificationPageRoute.name,
            path: '/setting/identification'),
        _i74.RouteConfig(TradeURLPageRoute.name,
            path: '/setting/steam/url', guards: [authGuard]),
        _i74.RouteConfig(ApiKeyPageRoute.name,
            path: '/setting/steam/api', guards: [authGuard]),
        _i74.RouteConfig(MsgSettingPageRoute.name,
            path: '/setting/msg', guards: [authGuard]),
        _i74.RouteConfig(SafePageRoute.name,
            path: '/setting/safe', guards: [authGuard]),
        _i74.RouteConfig(VerifyCodePageRoute.name, path: '/verify_code'),
        _i74.RouteConfig(PasswordSettingPageRoute.name,
            path: '/setting/password'),
        _i74.RouteConfig(SearchIndexPageRoute.name,
            path: '/search/page', guards: [authGuard]),
        _i74.RouteConfig(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage', guards: [authGuard]),
        _i74.RouteConfig(BrowserWidgetRoute.name, path: '/browser/:url')
      ];
}

/// generated route for
/// [_i1.RootTabsPage]
class RootTabsPageRoute extends _i74.PageRouteInfo<void> {
  const RootTabsPageRoute({List<_i74.PageRouteInfo>? children})
      : super(RootTabsPageRoute.name, path: '/', initialChildren: children);

  static const String name = 'RootTabsPageRoute';
}

/// generated route for
/// [_i2.TypeDetailPage]
class TypeDetailPageRoute extends _i74.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({_i75.Key? key, required String shortcutsValue})
      : super(TypeDetailPageRoute.name,
            path: '/market/type_detail',
            args: TypeDetailPageRouteArgs(
                key: key, shortcutsValue: shortcutsValue));

  static const String name = 'TypeDetailPageRoute';
}

class TypeDetailPageRouteArgs {
  const TypeDetailPageRouteArgs({this.key, required this.shortcutsValue});

  final _i75.Key? key;

  final String shortcutsValue;

  @override
  String toString() {
    return 'TypeDetailPageRouteArgs{key: $key, shortcutsValue: $shortcutsValue}';
  }
}

/// generated route for
/// [_i3.AccessoryCategoryDetailPage]
class AccessoryCategoryDetailPageRoute
    extends _i74.PageRouteInfo<AccessoryCategoryDetailPageRouteArgs> {
  AccessoryCategoryDetailPageRoute(
      {_i75.Key? key, required String? marketHashName})
      : super(AccessoryCategoryDetailPageRoute.name,
            path: '/market/spu/page',
            args: AccessoryCategoryDetailPageRouteArgs(
                key: key, marketHashName: marketHashName),
            rawQueryParams: {'name': marketHashName});

  static const String name = 'AccessoryCategoryDetailPageRoute';
}

class AccessoryCategoryDetailPageRouteArgs {
  const AccessoryCategoryDetailPageRouteArgs(
      {this.key, required this.marketHashName});

  final _i75.Key? key;

  final String? marketHashName;

  @override
  String toString() {
    return 'AccessoryCategoryDetailPageRouteArgs{key: $key, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i4.SecondaryDetails]
class SecondaryDetailsRoute
    extends _i74.PageRouteInfo<SecondaryDetailsRouteArgs> {
  SecondaryDetailsRoute(
      {_i75.Key? key,
      required String? appAsset,
      required String? steamAppAsset,
      bool? fromMarket})
      : super(SecondaryDetailsRoute.name,
            path: '/market/sku/page',
            args: SecondaryDetailsRouteArgs(
                key: key,
                appAsset: appAsset,
                steamAppAsset: steamAppAsset,
                fromMarket: fromMarket),
            rawQueryParams: {
              'appAsset': appAsset,
              'steamAppAsset': steamAppAsset
            });

  static const String name = 'SecondaryDetailsRoute';
}

class SecondaryDetailsRouteArgs {
  const SecondaryDetailsRouteArgs(
      {this.key,
      required this.appAsset,
      required this.steamAppAsset,
      this.fromMarket});

  final _i75.Key? key;

  final String? appAsset;

  final String? steamAppAsset;

  final bool? fromMarket;

  @override
  String toString() {
    return 'SecondaryDetailsRouteArgs{key: $key, appAsset: $appAsset, steamAppAsset: $steamAppAsset, fromMarket: $fromMarket}';
  }
}

/// generated route for
/// [_i5.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(DemoSearchEnterPageRoute.name, path: '/demo/demoSearchEnter');

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i6.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(DemoSearchKeyWordPageRoute.name, path: '/demo/demoSearchKeyword');

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i7.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(DemoCustomTabBarPageRoute.name, path: '/demo/demoCustomTabBar');

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i8.AppDialogDemoPage]
class AppDialogDemoPageRoute
    extends _i74.PageRouteInfo<AppDialogDemoPageRouteArgs> {
  AppDialogDemoPageRoute({_i75.Key? key})
      : super(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage',
            args: AppDialogDemoPageRouteArgs(key: key));

  static const String name = 'AppDialogDemoPageRoute';
}

class AppDialogDemoPageRouteArgs {
  const AppDialogDemoPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'AppDialogDemoPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i9.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(DemoTabAppBarPageRoute.name, path: '/demo/demoTabAppBarPage');

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i10.DemoNetImagePage]
class DemoNetImagePageRoute extends _i74.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(DemoNetImagePageRoute.name, path: '/demo/demoNetImagePage');

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i11.DemoScreenRotate]
class DemoScreenRotateRoute extends _i74.PageRouteInfo<void> {
  const DemoScreenRotateRoute()
      : super(DemoScreenRotateRoute.name, path: '/demo/demoScreenRotate');

  static const String name = 'DemoScreenRotateRoute';
}

/// generated route for
/// [_i12.DemoShowGifPage]
class DemoShowGifPageRoute extends _i74.PageRouteInfo<void> {
  const DemoShowGifPageRoute()
      : super(DemoShowGifPageRoute.name, path: '/demo/demoShowGifPage');

  static const String name = 'DemoShowGifPageRoute';
}

/// generated route for
/// [_i13.DemoSliverAppBarPage]
class DemoSliverAppBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSliverAppBarPageRoute()
      : super(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage');

  static const String name = 'DemoSliverAppBarPageRoute';
}

/// generated route for
/// [_i14.DemoIntlPage]
class DemoIntlPageRoute extends _i74.PageRouteInfo<void> {
  const DemoIntlPageRoute()
      : super(DemoIntlPageRoute.name, path: '/demo/demoIntlPage');

  static const String name = 'DemoIntlPageRoute';
}

/// generated route for
/// [_i15.DemoPlaceholderPage]
class DemoPlaceholderPageRoute extends _i74.PageRouteInfo<void> {
  const DemoPlaceholderPageRoute()
      : super(DemoPlaceholderPageRoute.name, path: '/demo/demoPlaceholderPage');

  static const String name = 'DemoPlaceholderPageRoute';
}

/// generated route for
/// [_i16.AsyncWidgetDemoPage]
class AsyncWidgetDemoPageRoute extends _i74.PageRouteInfo<void> {
  const AsyncWidgetDemoPageRoute()
      : super(AsyncWidgetDemoPageRoute.name, path: 'demos/async');

  static const String name = 'AsyncWidgetDemoPageRoute';
}

/// generated route for
/// [_i17.Login]
class LoginRoute extends _i74.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i75.Key? key, void Function({_i77.Account? user})? onResult})
      : super(LoginRoute.name,
            path: '/login', args: LoginRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.onResult});

  final _i75.Key? key;

  final void Function({_i77.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i18.LoginByPasswordPage]
class LoginByPasswordPageRoute
    extends _i74.PageRouteInfo<LoginByPasswordPageRouteArgs> {
  LoginByPasswordPageRoute(
      {_i75.Key? key, void Function({_i77.Account? user})? onResult})
      : super(LoginByPasswordPageRoute.name,
            path: '/loginByPassword',
            args: LoginByPasswordPageRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginByPasswordPageRoute';
}

class LoginByPasswordPageRouteArgs {
  const LoginByPasswordPageRouteArgs({this.key, this.onResult});

  final _i75.Key? key;

  final void Function({_i77.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginByPasswordPageRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i19.TransactionQuotationAssistantPage]
class TransactionQuotationAssistantPageRoute extends _i74.PageRouteInfo<void> {
  const TransactionQuotationAssistantPageRoute()
      : super(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant');

  static const String name = 'TransactionQuotationAssistantPageRoute';
}

/// generated route for
/// [_i20.SteamToSellPage]
class SteamToSellPageRoute extends _i74.PageRouteInfo<void> {
  const SteamToSellPageRoute()
      : super(SteamToSellPageRoute.name, path: 'stocks/steam');

  static const String name = 'SteamToSellPageRoute';
}

/// generated route for
/// [_i21.ConfirmPricePage]
class ConfirmPricePageRoute
    extends _i74.PageRouteInfo<ConfirmPricePageRouteArgs> {
  ConfirmPricePageRoute(
      {_i75.Key? key,
      required List<_i78.ModifyPriceStockDate> items,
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

  final _i75.Key? key;

  final List<_i78.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ConfirmPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i22.SellingStockPage]
class SellingStockPageRoute
    extends _i74.PageRouteInfo<SellingStockPageRouteArgs> {
  SellingStockPageRoute({_i75.Key? key, bool enableNavigationBar = false})
      : super(SellingStockPageRoute.name,
            path: 'stocks/selling',
            args: SellingStockPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'SellingStockPageRoute';
}

class SellingStockPageRouteArgs {
  const SellingStockPageRouteArgs({this.key, this.enableNavigationBar = false});

  final _i75.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SellingStockPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i23.ModifyPricePage]
class ModifyPricePageRoute
    extends _i74.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute(
      {_i75.Key? key, required List<_i78.ModifyPriceStockDate> items})
      : super(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify',
            args: ModifyPricePageRouteArgs(key: key, items: items));

  static const String name = 'ModifyPricePageRoute';
}

class ModifyPricePageRouteArgs {
  const ModifyPricePageRouteArgs({this.key, required this.items});

  final _i75.Key? key;

  final List<_i78.ModifyPriceStockDate> items;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items}';
  }
}

/// generated route for
/// [_i24.ShopSettingPage]
class ShopSettingPageRoute
    extends _i74.PageRouteInfo<ShopSettingPageRouteArgs> {
  ShopSettingPageRoute({_i75.Key? key, _i79.PageNameEnum? fromPage})
      : super(ShopSettingPageRoute.name,
            path: 'shop/setting',
            args: ShopSettingPageRouteArgs(key: key, fromPage: fromPage));

  static const String name = 'ShopSettingPageRoute';
}

class ShopSettingPageRouteArgs {
  const ShopSettingPageRouteArgs({this.key, this.fromPage});

  final _i75.Key? key;

  final _i79.PageNameEnum? fromPage;

  @override
  String toString() {
    return 'ShopSettingPageRouteArgs{key: $key, fromPage: $fromPage}';
  }
}

/// generated route for
/// [_i25.BuyOrderPage]
class BuyOrderPageRoute extends _i74.PageRouteInfo<void> {
  const BuyOrderPageRoute() : super(BuyOrderPageRoute.name, path: 'orders/buy');

  static const String name = 'BuyOrderPageRoute';
}

/// generated route for
/// [_i26.BuyOrderWaitingPayPage]
class BuyOrderWaitingPayPageRoute extends _i74.PageRouteInfo<void> {
  const BuyOrderWaitingPayPageRoute()
      : super(BuyOrderWaitingPayPageRoute.name, path: 'orders/buy/waiting_pay');

  static const String name = 'BuyOrderWaitingPayPageRoute';
}

/// generated route for
/// [_i27.BuyOrderWaitingReceivePage]
class BuyOrderWaitingReceivePageRoute extends _i74.PageRouteInfo<void> {
  const BuyOrderWaitingReceivePageRoute()
      : super(BuyOrderWaitingReceivePageRoute.name,
            path: 'orders/buy/waiting_receive');

  static const String name = 'BuyOrderWaitingReceivePageRoute';
}

/// generated route for
/// [_i28.BuyOrderWaitingSendTradePage]
class BuyOrderWaitingSendTradePageRoute extends _i74.PageRouteInfo<void> {
  const BuyOrderWaitingSendTradePageRoute()
      : super(BuyOrderWaitingSendTradePageRoute.name,
            path: 'orders/buy/waiting_send_trade');

  static const String name = 'BuyOrderWaitingSendTradePageRoute';
}

/// generated route for
/// [_i29.SellOrderPage]
class SellOrderPageRoute extends _i74.PageRouteInfo<void> {
  const SellOrderPageRoute()
      : super(SellOrderPageRoute.name, path: 'orders/sell');

  static const String name = 'SellOrderPageRoute';
}

/// generated route for
/// [_i30.SellOrderWaitingDeliverPage]
class SellOrderWaitingDeliverPageRoute extends _i74.PageRouteInfo<void> {
  const SellOrderWaitingDeliverPageRoute()
      : super(SellOrderWaitingDeliverPageRoute.name,
            path: 'orders/sell/waiting_deliver');

  static const String name = 'SellOrderWaitingDeliverPageRoute';
}

/// generated route for
/// [_i31.OrderDetailPage]
class OrderDetailPageRoute
    extends _i74.PageRouteInfo<OrderDetailPageRouteArgs> {
  OrderDetailPageRoute(
      {_i75.Key? key,
      required String orderId,
      required _i79.PageNameEnum? pageFrom})
      : super(OrderDetailPageRoute.name,
            path: 'orders/:id',
            args: OrderDetailPageRouteArgs(
                key: key, orderId: orderId, pageFrom: pageFrom),
            rawPathParams: {'id': orderId});

  static const String name = 'OrderDetailPageRoute';
}

class OrderDetailPageRouteArgs {
  const OrderDetailPageRouteArgs(
      {this.key, required this.orderId, required this.pageFrom});

  final _i75.Key? key;

  final String orderId;

  final _i79.PageNameEnum? pageFrom;

  @override
  String toString() {
    return 'OrderDetailPageRouteArgs{key: $key, orderId: $orderId, pageFrom: $pageFrom}';
  }
}

/// generated route for
/// [_i32.SystemSettingPage]
class SystemSettingPageRoute extends _i74.PageRouteInfo<void> {
  const SystemSettingPageRoute()
      : super(SystemSettingPageRoute.name, path: '/setting');

  static const String name = 'SystemSettingPageRoute';
}

/// generated route for
/// [_i33.AccountSettingPage]
class AccountSettingPageRoute extends _i74.PageRouteInfo<void> {
  const AccountSettingPageRoute()
      : super(AccountSettingPageRoute.name, path: '/setting/account');

  static const String name = 'AccountSettingPageRoute';
}

/// generated route for
/// [_i34.SettingPushPage]
class SettingPushPageRoute extends _i74.PageRouteInfo<void> {
  const SettingPushPageRoute()
      : super(SettingPushPageRoute.name, path: '/setting/push');

  static const String name = 'SettingPushPageRoute';
}

/// generated route for
/// [_i35.AboutPage]
class AboutPageRoute extends _i74.PageRouteInfo<void> {
  const AboutPageRoute() : super(AboutPageRoute.name, path: '/setting/about');

  static const String name = 'AboutPageRoute';
}

/// generated route for
/// [_i36.BindPhonePage]
class BindPhonePageRoute extends _i74.PageRouteInfo<void> {
  const BindPhonePageRoute()
      : super(BindPhonePageRoute.name, path: '/setting/bind_phone');

  static const String name = 'BindPhonePageRoute';
}

/// generated route for
/// [_i37.LanguageSetting]
class LanguageSettingRoute extends _i74.PageRouteInfo<void> {
  const LanguageSettingRoute()
      : super(LanguageSettingRoute.name, path: '/setting/language');

  static const String name = 'LanguageSettingRoute';
}

/// generated route for
/// [_i38.SteamSettingPage]
class SteamSettingPageRoute extends _i74.PageRouteInfo<void> {
  const SteamSettingPageRoute()
      : super(SteamSettingPageRoute.name, path: '/setting/steam');

  static const String name = 'SteamSettingPageRoute';
}

/// generated route for
/// [_i39.WalletPage]
class WalletPageRoute extends _i74.PageRouteInfo<void> {
  const WalletPageRoute() : super(WalletPageRoute.name, path: '/my/wallet');

  static const String name = 'WalletPageRoute';
}

/// generated route for
/// [_i40.WalletFlowLogPage]
class WalletFlowLogPageRoute extends _i74.PageRouteInfo<void> {
  const WalletFlowLogPageRoute()
      : super(WalletFlowLogPageRoute.name, path: '/my/wallet/flow');

  static const String name = 'WalletFlowLogPageRoute';
}

/// generated route for
/// [_i41.RechargeLogPage]
class RechargeLogPageRoute extends _i74.PageRouteInfo<void> {
  const RechargeLogPageRoute()
      : super(RechargeLogPageRoute.name, path: '/my/wallet/charge');

  static const String name = 'RechargeLogPageRoute';
}

/// generated route for
/// [_i42.WithdrawLogPage]
class WithdrawLogPageRoute extends _i74.PageRouteInfo<void> {
  const WithdrawLogPageRoute()
      : super(WithdrawLogPageRoute.name, path: '/wallet/withdraw/log');

  static const String name = 'WithdrawLogPageRoute';
}

/// generated route for
/// [_i43.WebViewPage]
class WebViewPageRoute extends _i74.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i80.WebViewCookie>? initialCookies,
      _i75.Key? key})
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

  final List<_i80.WebViewCookie>? initialCookies;

  final _i75.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i44.InvisibleWebViewPage]
class InvisibleWebViewPageRoute
    extends _i74.PageRouteInfo<InvisibleWebViewPageRouteArgs> {
  InvisibleWebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i80.WebViewCookie>? initialCookies,
      _i75.Key? key})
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

  final List<_i80.WebViewCookie>? initialCookies;

  final _i75.Key? key;

  @override
  String toString() {
    return 'InvisibleWebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i45.SplashPage]
class SplashPageRoute extends _i74.PageRouteInfo<void> {
  const SplashPageRoute() : super(SplashPageRoute.name, path: '/splashPage');

  static const String name = 'SplashPageRoute';
}

/// generated route for
/// [_i46.HelpCenter]
class HelpCenterRoute extends _i74.PageRouteInfo<void> {
  const HelpCenterRoute() : super(HelpCenterRoute.name, path: '/help');

  static const String name = 'HelpCenterRoute';
}

/// generated route for
/// [_i47.HelpDetail]
class HelpDetailRoute extends _i74.PageRouteInfo<HelpDetailRouteArgs> {
  HelpDetailRoute({_i75.Key? key, required int idx})
      : super(HelpDetailRoute.name,
            path: '/help/detail',
            args: HelpDetailRouteArgs(key: key, idx: idx));

  static const String name = 'HelpDetailRoute';
}

class HelpDetailRouteArgs {
  const HelpDetailRouteArgs({this.key, required this.idx});

  final _i75.Key? key;

  final int idx;

  @override
  String toString() {
    return 'HelpDetailRouteArgs{key: $key, idx: $idx}';
  }
}

/// generated route for
/// [_i48.SignUpPage]
class SignUpPageRoute extends _i74.PageRouteInfo<SignUpPageRouteArgs> {
  SignUpPageRoute(
      {required _i77.PackAccountRegedit? accountInfo, _i75.Key? key})
      : super(SignUpPageRoute.name,
            path: '/signup',
            args: SignUpPageRouteArgs(accountInfo: accountInfo, key: key),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SignUpPageRoute';
}

class SignUpPageRouteArgs {
  const SignUpPageRouteArgs({required this.accountInfo, this.key});

  final _i77.PackAccountRegedit? accountInfo;

  final _i75.Key? key;

  @override
  String toString() {
    return 'SignUpPageRouteArgs{accountInfo: $accountInfo, key: $key}';
  }
}

/// generated route for
/// [_i49.GuideOnePage]
class GuideOnePageRoute extends _i74.PageRouteInfo<void> {
  const GuideOnePageRoute()
      : super(GuideOnePageRoute.name, path: '/guide/transaction/first');

  static const String name = 'GuideOnePageRoute';
}

/// generated route for
/// [_i50.GuideTwoPage]
class GuideTwoPageRoute extends _i74.PageRouteInfo<void> {
  const GuideTwoPageRoute()
      : super(GuideTwoPageRoute.name, path: '/guide/transaction/second');

  static const String name = 'GuideTwoPageRoute';
}

/// generated route for
/// [_i51.SteamInfoPage]
class SteamInfoPageRoute extends _i74.PageRouteInfo<SteamInfoPageRouteArgs> {
  SteamInfoPageRoute(
      {required _i77.PackAccountRegedit? accountInfo, _i75.Key? key})
      : super(SteamInfoPageRoute.name,
            path: '/register/steam_config',
            args: SteamInfoPageRouteArgs(accountInfo: accountInfo, key: key),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SteamInfoPageRoute';
}

class SteamInfoPageRouteArgs {
  const SteamInfoPageRouteArgs({required this.accountInfo, this.key});

  final _i77.PackAccountRegedit? accountInfo;

  final _i75.Key? key;

  @override
  String toString() {
    return 'SteamInfoPageRouteArgs{accountInfo: $accountInfo, key: $key}';
  }
}

/// generated route for
/// [_i52.WantCreationPage]
class WantCreationPageRoute
    extends _i74.PageRouteInfo<WantCreationPageRouteArgs> {
  WantCreationPageRoute({_i75.Key? key, required String? marketHashName})
      : super(WantCreationPageRoute.name,
            path: '/want/launch',
            args: WantCreationPageRouteArgs(
                key: key, marketHashName: marketHashName));

  static const String name = 'WantCreationPageRoute';
}

class WantCreationPageRouteArgs {
  const WantCreationPageRouteArgs({this.key, required this.marketHashName});

  final _i75.Key? key;

  final String? marketHashName;

  @override
  String toString() {
    return 'WantCreationPageRouteArgs{key: $key, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i53.CollectionPage]
class CollectionPageRoute extends _i74.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute(
      {_i75.Key? key, required _i53.CollectionType collectionType})
      : super(CollectionPageRoute.name,
            path: '/my/follow',
            args: CollectionPageRouteArgs(
                key: key, collectionType: collectionType));

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({this.key, required this.collectionType});

  final _i75.Key? key;

  final _i53.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i54.MessagesPage]
class MessagesPageRoute extends _i74.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i75.Key? key, _i54.MessageType? messageType})
      : super(MessagesPageRoute.name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, messageType: messageType));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.messageType});

  final _i75.Key? key;

  final _i54.MessageType? messageType;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, messageType: $messageType}';
  }
}

/// generated route for
/// [_i55.BuyPayPage]
class BuyPayPageRoute extends _i74.PageRouteInfo<void> {
  const BuyPayPageRoute() : super(BuyPayPageRoute.name, path: '/my/buy/pay');

  static const String name = 'BuyPayPageRoute';
}

/// generated route for
/// [_i56.BuyLogPage]
class BuyLogPageRoute extends _i74.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute(
      {_i75.Key? key,
      required bool orderBySell,
      required _i81.OrderStatusEnum orderFilterType,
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

  final _i75.Key? key;

  final bool orderBySell;

  final _i81.OrderStatusEnum orderFilterType;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, orderBySell: $orderBySell, orderFilterType: $orderFilterType, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i57.WantTabsPage]
class WantTabsPageRoute extends _i74.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute(
      {_i75.Key? key,
      _i57.WantTabsPageTab defaultTab = _i57.WantTabsPageTab.launch})
      : super(WantTabsPageRoute.name,
            path: '/my/want/tabs',
            args: WantTabsPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs(
      {this.key, this.defaultTab = _i57.WantTabsPageTab.launch});

  final _i75.Key? key;

  final _i57.WantTabsPageTab defaultTab;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i58.WantAccessoryPickerPage]
class WantAccessoryPickerPageRoute extends _i74.PageRouteInfo<void> {
  const WantAccessoryPickerPageRoute()
      : super(WantAccessoryPickerPageRoute.name, path: '/my/want/receive');

  static const String name = 'WantAccessoryPickerPageRoute';
}

/// generated route for
/// [_i59.WantDetail]
class WantDetailRoute extends _i74.PageRouteInfo<WantDetailRouteArgs> {
  WantDetailRoute(
      {_i75.Key? key,
      required _i77.Wanted item,
      required _i79.PageNameEnum pageFrom})
      : super(WantDetailRoute.name,
            path: '/want/detail',
            args:
                WantDetailRouteArgs(key: key, item: item, pageFrom: pageFrom));

  static const String name = 'WantDetailRoute';
}

class WantDetailRouteArgs {
  const WantDetailRouteArgs(
      {this.key, required this.item, required this.pageFrom});

  final _i75.Key? key;

  final _i77.Wanted item;

  final _i79.PageNameEnum pageFrom;

  @override
  String toString() {
    return 'WantDetailRouteArgs{key: $key, item: $item, pageFrom: $pageFrom}';
  }
}

/// generated route for
/// [_i60.IdentificationPage]
class IdentificationPageRoute
    extends _i74.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i75.Key? key, required bool params})
      : super(IdentificationPageRoute.name,
            path: '/setting/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, required this.params});

  final _i75.Key? key;

  final bool params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i61.TradeURLPage]
class TradeURLPageRoute extends _i74.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({required String? url, _i75.Key? key})
      : super(TradeURLPageRoute.name,
            path: '/setting/steam/url',
            args: TradeURLPageRouteArgs(url: url, key: key),
            rawQueryParams: {'url': url});

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({required this.url, this.key});

  final String? url;

  final _i75.Key? key;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key}';
  }
}

/// generated route for
/// [_i62.ApiKeyPage]
class ApiKeyPageRoute extends _i74.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({required String? apiKey, _i75.Key? key})
      : super(ApiKeyPageRoute.name,
            path: '/setting/steam/api',
            args: ApiKeyPageRouteArgs(apiKey: apiKey, key: key),
            rawQueryParams: {'api_key': apiKey});

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({required this.apiKey, this.key});

  final String? apiKey;

  final _i75.Key? key;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{apiKey: $apiKey, key: $key}';
  }
}

/// generated route for
/// [_i63.MsgSettingPage]
class MsgSettingPageRoute extends _i74.PageRouteInfo<void> {
  const MsgSettingPageRoute()
      : super(MsgSettingPageRoute.name, path: '/setting/msg');

  static const String name = 'MsgSettingPageRoute';
}

/// generated route for
/// [_i64.SafePage]
class SafePageRoute extends _i74.PageRouteInfo<void> {
  const SafePageRoute() : super(SafePageRoute.name, path: '/setting/safe');

  static const String name = 'SafePageRoute';
}

/// generated route for
/// [_i65.VerifyCodePage]
class VerifyCodePageRoute extends _i74.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute(
      {_i75.Key? key,
      required String phoneNumber,
      void Function({_i77.Account? user})? onResult})
      : super(VerifyCodePageRoute.name,
            path: '/verify_code',
            args: VerifyCodePageRouteArgs(
                key: key, phoneNumber: phoneNumber, onResult: onResult));

  static const String name = 'VerifyCodePageRoute';
}

class VerifyCodePageRouteArgs {
  const VerifyCodePageRouteArgs(
      {this.key, required this.phoneNumber, this.onResult});

  final _i75.Key? key;

  final String phoneNumber;

  final void Function({_i77.Account? user})? onResult;

  @override
  String toString() {
    return 'VerifyCodePageRouteArgs{key: $key, phoneNumber: $phoneNumber, onResult: $onResult}';
  }
}

/// generated route for
/// [_i66.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i74.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute(
      {_i75.Key? key, String? phoneNumber, String? loginToken})
      : super(PasswordSettingPageRoute.name,
            path: '/setting/password',
            args: PasswordSettingPageRouteArgs(
                key: key, phoneNumber: phoneNumber, loginToken: loginToken));

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs(
      {this.key, this.phoneNumber, this.loginToken});

  final _i75.Key? key;

  final String? phoneNumber;

  final String? loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i67.SearchIndexPage]
class SearchIndexPageRoute
    extends _i74.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({_i75.Key? key, bool? getKeyWorkResult})
      : super(SearchIndexPageRoute.name,
            path: '/search/page',
            args: SearchIndexPageRouteArgs(
                key: key, getKeyWorkResult: getKeyWorkResult));

  static const String name = 'SearchIndexPageRoute';
}

class SearchIndexPageRouteArgs {
  const SearchIndexPageRouteArgs({this.key, this.getKeyWorkResult});

  final _i75.Key? key;

  final bool? getKeyWorkResult;

  @override
  String toString() {
    return 'SearchIndexPageRouteArgs{key: $key, getKeyWorkResult: $getKeyWorkResult}';
  }
}

/// generated route for
/// [_i68.ChangeNickNamePage]
class ChangeNickNamePageRoute extends _i74.PageRouteInfo<void> {
  const ChangeNickNamePageRoute()
      : super(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage');

  static const String name = 'ChangeNickNamePageRoute';
}

/// generated route for
/// [_i69.BrowserWidget]
class BrowserWidgetRoute extends _i74.PageRouteInfo<BrowserWidgetRouteArgs> {
  BrowserWidgetRoute(
      {_i75.Key? key,
      required String url,
      String? title,
      bool useDocumentTitle = false,
      _i82.BrowserListener? listener})
      : super(BrowserWidgetRoute.name,
            path: '/browser/:url',
            args: BrowserWidgetRouteArgs(
                key: key,
                url: url,
                title: title,
                useDocumentTitle: useDocumentTitle,
                listener: listener),
            rawPathParams: {'url': url});

  static const String name = 'BrowserWidgetRoute';
}

class BrowserWidgetRouteArgs {
  const BrowserWidgetRouteArgs(
      {this.key,
      required this.url,
      this.title,
      this.useDocumentTitle = false,
      this.listener});

  final _i75.Key? key;

  final String url;

  final String? title;

  final bool useDocumentTitle;

  final _i82.BrowserListener? listener;

  @override
  String toString() {
    return 'BrowserWidgetRouteArgs{key: $key, url: $url, title: $title, useDocumentTitle: $useDocumentTitle, listener: $listener}';
  }
}

/// generated route for
/// [_i70.HomePage]
class HomePageRoute extends _i74.PageRouteInfo<void> {
  const HomePageRoute() : super(HomePageRoute.name, path: 'root-tabs-home');

  static const String name = 'HomePageRoute';
}

/// generated route for
/// [_i71.ShoppingMall]
class ShoppingMallRoute extends _i74.PageRouteInfo<void> {
  const ShoppingMallRoute()
      : super(ShoppingMallRoute.name, path: 'root-tabs-mall');

  static const String name = 'ShoppingMallRoute';
}

/// generated route for
/// [_i72.StocksManagerPage]
class StocksManagerPageRoute
    extends _i74.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute(
      {_i75.Key? key,
      _i72.StocksManagerPageTab defaultTab = _i72.StocksManagerPageTab.stocks,
      bool asRootPage = false})
      : super(StocksManagerPageRoute.name,
            path: 'root-tabs-inventory',
            args: StocksManagerPageRouteArgs(
                key: key, defaultTab: defaultTab, asRootPage: asRootPage));

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs(
      {this.key,
      this.defaultTab = _i72.StocksManagerPageTab.stocks,
      this.asRootPage = false});

  final _i75.Key? key;

  final _i72.StocksManagerPageTab defaultTab;

  final bool asRootPage;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab, asRootPage: $asRootPage}';
  }
}

/// generated route for
/// [_i73.Myself]
class MyselfRoute extends _i74.PageRouteInfo<void> {
  const MyselfRoute() : super(MyselfRoute.name, path: 'root-tabs-myself');

  static const String name = 'MyselfRoute';
}
