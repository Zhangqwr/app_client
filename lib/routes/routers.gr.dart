// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart' as _i75;
import 'package:flutter/material.dart' as _i76;
import 'package:openapi/openapi.dart' as _i78;
import 'package:webview_flutter/webview_flutter.dart' as _i80;

import '../pages/app_main/app_main.dart' as _i29;
import '../pages/demo/demo_custom_tab_bar.dart' as _i4;
import '../pages/demo/demo_intl_page.dart' as _i11;
import '../pages/demo/demo_netimage.dart' as _i7;
import '../pages/demo/demo_placeholder_page.dart' as _i12;
import '../pages/demo/demo_screen_rotate.dart' as _i8;
import '../pages/demo/demo_search_enter_page.dart' as _i2;
import '../pages/demo/demo_search_keyword_page.dart' as _i3;
import '../pages/demo/demo_show_gif_page.dart' as _i9;
import '../pages/demo/demo_sliverAppBar_page.dart' as _i10;
import '../pages/demo/demo_tab_app_bar_page.dart' as _i6;
import '../pages/help/help_center.dart' as _i33;
import '../pages/help/help_detail.dart' as _i34;
import '../pages/levelDetails/levelDetails.dart' as _i41;
import '../pages/levelDetails/secondaryDetails.dart' as _i42;
import '../pages/Login/guide_one.dart' as _i38;
import '../pages/Login/guide_two.dart' as _i39;
import '../pages/Login/login.dart' as _i13;
import '../pages/Login/login_by_password.dart' as _i14;
import '../pages/Login/password_setting.dart' as _i72;
import '../pages/Login/sign_up.dart' as _i37;
import '../pages/Login/steam_info.dart' as _i40;
import '../pages/Login/verify_code.dart' as _i70;
import '../pages/market/type_detail_page.dart' as _i1;
import '../pages/myself/buy_pay.dart' as _i48;
import '../pages/myself/collection_page.dart' as _i46;
import '../pages/myself/messages.dart' as _i47;
import '../pages/myself/myself.dart' as _i35;
import '../pages/myself/purchase_record/buy_log.dart' as _i49;
import '../pages/myself/sale_record.dart' as _i54;
import '../pages/myself/sell_ing.dart' as _i52;
import '../pages/myself/sell_log.dart' as _i53;
import '../pages/myself/sell_sending.dart' as _i51;
import '../pages/myself/sells.dart' as _i50;
import '../pages/myself/setting_push.dart' as _i26;
import '../pages/myself/transaction_quotation_assistant.dart' as _i15;
import '../pages/myself/wallet.dart' as _i36;
import '../pages/myself/wallet_charge_log.dart' as _i44;
import '../pages/myself/wallet_flow_log.dart' as _i45;
import '../pages/myself/wanting.dart' as _i57;
import '../pages/order/detail/order_detail_page.dart' as _i22;
import '../pages/order/list/orders_want_receiving_page.dart' as _i23;
import '../pages/order/order_utils.dart' as _i81;
import '../pages/orderby/index.dart' as _i43;
import '../pages/search/search_index_page.dart' as _i73;
import '../pages/settings/about.dart' as _i27;
import '../pages/settings/account_setting.dart' as _i25;
import '../pages/settings/api_key.dart' as _i64;
import '../pages/settings/bind_phone.dart' as _i28;
import '../pages/settings/change_nickname.dart' as _i74;
import '../pages/settings/identification.dart' as _i61;
import '../pages/settings/msg_setting.dart' as _i66;
import '../pages/settings/safe_setting.dart' as _i67;
import '../pages/settings/seller.dart' as _i69;
import '../pages/settings/steam_setting.dart' as _i62;
import '../pages/settings/store_setting.dart' as _i65;
import '../pages/settings/system_setting.dart' as _i24;
import '../pages/settings/trade_url.dart' as _i63;
import '../pages/settings/wechat.dart' as _i68;
import '../pages/shop/shop_setting.dart' as _i21;
import '../pages/SplashPage/SplashPage.dart' as _i32;
import '../pages/stocks/confirm_price.dart' as _i17;
import '../pages/stocks/modify_price.dart' as _i20;
import '../pages/stocks/selling_stocks.dart' as _i18;
import '../pages/stocks/steam_to_sell.dart' as _i16;
import '../pages/stocks/stocks_manager.dart' as _i19;
import '../pages/stocks/wait_for_sending.dart' as _i71;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i79;
import '../pages/want/want_detail.dart' as _i58;
import '../pages/want/want_launch.dart' as _i59;
import '../pages/want/want_log.dart' as _i60;
import '../pages/want/want_recv.dart' as _i56;
import '../pages/want/want_tabs.dart' as _i55;
import '../widgets/dialog/demo.dart' as _i5;
import '../widgets/invisible_webview_page.dart' as _i31;
import '../widgets/webview_page.dart' as _i30;
import 'routers.dart' as _i77;

class AppRouter extends _i75.RootStackRouter {
  AppRouter(
      {_i76.GlobalKey<_i76.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i77.AuthGuard authGuard;

  @override
  final Map<String, _i75.PageFactory> pagesMap = {
    TypeDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<TypeDetailPageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.TypeDetailPage(
              key: args.key, shortcutsValue: args.shortcutsValue));
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.DemoSearchEnterPage());
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.DemoSearchKeyWordPage());
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.DemoCustomTabBarPage());
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.AppDialogDemoPage(key: args.key));
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.DemoTabAppBarPage());
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.DemoNetImagePage());
    },
    DemoScreenRotateRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i8.DemoScreenRotate());
    },
    DemoShowGifPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i9.DemoShowGifPage());
    },
    DemoSliverAppBarPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i10.DemoSliverAppBarPage());
    },
    DemoIntlPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i11.DemoIntlPage());
    },
    DemoPlaceholderPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i12.DemoPlaceholderPage());
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i13.Login(key: args.key, onResult: args.onResult));
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i14.LoginByPasswordPage(key: args.key, onResult: args.onResult));
    },
    TransactionQuotationAssistantPageRoute.name: (routeData) {
      final args = routeData.argsAs<TransactionQuotationAssistantPageRouteArgs>(
          orElse: () => const TransactionQuotationAssistantPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i15.TransactionQuotationAssistantPage(
              key: args.key, params: args.params));
    },
    SteamToSellPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i16.SteamToSellPage());
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.ConfirmPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i18.SellingStockPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i19.StocksManagerPage(
              key: args.key, defaultTab: args.defaultTab));
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i20.ModifyPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    ShopSettingPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i21.ShopSettingPage());
    },
    OrderDetailPageRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<OrderDetailPageRouteArgs>(
          orElse: () =>
              OrderDetailPageRouteArgs(orderId: pathParams.getString('id')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i22.OrderDetailPage(key: args.key, orderId: args.orderId));
    },
    OrdersWantReceivingPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i23.OrdersWantReceivingPage());
    },
    SystemSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SystemSettingPageRouteArgs>(
          orElse: () => const SystemSettingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: _i24.SystemSettingPage(key: args.key));
    },
    AccountSettingPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i25.AccountSettingPage());
    },
    SettingPushPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i26.SettingPushPage());
    },
    AboutPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i27.AboutPage());
    },
    BindPhonePageRoute.name: (routeData) {
      final args = routeData.argsAs<BindPhonePageRouteArgs>(
          orElse: () => const BindPhonePageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i28.BindPhonePage(key: args.key, params: args.params));
    },
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i29.AppMain(key: args.key, initIndex: args.initIndex));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url'),
              initialCookies: queryParams.get('initialCookies')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i30.WebViewPage(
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
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i31.InvisibleWebViewPage(
              args.token, args.title, args.url, args.initialCookies,
              key: args.key));
    },
    SplashPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i32.SplashPage());
    },
    HelpCenterRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i33.HelpCenter());
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i34.HelpDetail(key: args.key, idx: args.idx));
    },
    MyselfRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i35.Myself());
    },
    WalletPageRoute.name: (routeData) {
      final args = routeData.argsAs<WalletPageRouteArgs>(
          orElse: () => const WalletPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i36.WalletPage(key: args.key, params: args.params));
    },
    SignUpPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SignUpPageRouteArgs>(
          orElse: () =>
              SignUpPageRouteArgs(accountInfo: queryParams.get('accountInfo')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i37.SignUpPage(args.accountInfo,
              key: args.key, params: args.params));
    },
    GuideOnePageRoute.name: (routeData) {
      final args = routeData.argsAs<GuideOnePageRouteArgs>(
          orElse: () => const GuideOnePageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i38.GuideOnePage(key: args.key, params: args.params));
    },
    GuideTwoPageRoute.name: (routeData) {
      final args = routeData.argsAs<GuideTwoPageRouteArgs>(
          orElse: () => const GuideTwoPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i39.GuideTwoPage(key: args.key, params: args.params));
    },
    SteamInfoPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SteamInfoPageRouteArgs>(
          orElse: () => SteamInfoPageRouteArgs(
              accountInfo: queryParams.get('accountInfo')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i40.SteamInfoPage(args.accountInfo,
              key: args.key, params: args.params));
    },
    LevelDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<LevelDetailsRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i41.LevelDetails(
              key: args.key,
              marketHashName: args.marketHashName,
              itemId: args.itemId));
    },
    SecondaryDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<SecondaryDetailsRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i42.SecondaryDetails(key: args.key, goodsId: args.goodsId));
    },
    OrderbyRoute.name: (routeData) {
      final args = routeData.argsAs<OrderbyRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i43.Orderby(key: args.key, itemId: args.itemId));
    },
    WalletChargeLogPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i44.WalletChargeLogPage());
    },
    WalletFlowLogPageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i45.WalletFlowLogPage());
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i46.CollectionPage(
              key: args.key, collectionType: args.collectionType));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i47.MessagesPage(key: args.key, messageType: args.messageType));
    },
    BuyPayPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyPayPageRouteArgs>(
          orElse: () => const BuyPayPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i48.BuyPayPage(key: args.key, params: args.params));
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i49.BuyLogPage(
              key: args.key,
              orderBySell: args.orderBySell,
              orderFilterType: args.orderFilterType));
    },
    SellsPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellsPageRouteArgs>(
          orElse: () => const SellsPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i50.SellsPage(key: args.key, params: args.params));
    },
    SellSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellSendingPageRouteArgs>(
          orElse: () => const SellSendingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i51.SellSendingPage(key: args.key, params: args.params));
    },
    SellingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingPageRouteArgs>(
          orElse: () => const SellingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i52.SellingPage(key: args.key, params: args.params));
    },
    SellLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellLogPageRouteArgs>(
          orElse: () => const SellLogPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i53.SellLogPage(key: args.key, params: args.params));
    },
    SaleRecordRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i54.SaleRecord());
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>(
          orElse: () => const WantTabsPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i55.WantTabsPage(key: args.key, defaultTab: args.defaultTab));
    },
    WantRecvPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantRecvPageRouteArgs>(
          orElse: () => const WantRecvPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i56.WantRecvPage(key: args.key, params: args.params));
    },
    WantingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantingPageRouteArgs>(
          orElse: () => const WantingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i57.WantingPage(key: args.key, params: args.params));
    },
    WantDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WantDetailRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i58.WantDetail(key: args.key, item: args.item));
    },
    WantLaunchPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLaunchPageRouteArgs>(
          orElse: () => const WantLaunchPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i59.WantLaunchPage(key: args.key, params: args.params));
    },
    WantLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLogPageRouteArgs>(
          orElse: () => const WantLogPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i60.WantLogPage(key: args.key, params: args.params));
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i61.IdentificationPage(key: args.key, params: args.params));
    },
    SteamSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamSettingPageRouteArgs>(
          orElse: () => const SteamSettingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i62.SteamSettingPage(key: args.key, params: args.params));
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i63.TradeURLPage(args.url, key: args.key, params: args.params));
    },
    ApiKeyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () =>
              ApiKeyPageRouteArgs(apiKey: queryParams.optString('api_key')));
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i64.ApiKeyPage(args.apiKey, key: args.key, params: args.params));
    },
    StoreSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<StoreSettingPageRouteArgs>(
          orElse: () => const StoreSettingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i65.StoreSettingPage(key: args.key, params: args.params));
    },
    MsgSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<MsgSettingPageRouteArgs>(
          orElse: () => const MsgSettingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i66.MsgSettingPage(key: args.key, params: args.params));
    },
    SafePageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i67.SafePage());
    },
    WechatPageRoute.name: (routeData) {
      final args = routeData.argsAs<WechatPageRouteArgs>(
          orElse: () => const WechatPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i68.WechatPage(key: args.key, params: args.params));
    },
    SellerPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellerPageRouteArgs>(
          orElse: () => const SellerPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i69.SellerPage(key: args.key, params: args.params));
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i70.VerifyCodePage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              onResult: args.onResult));
    },
    WaitForSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WaitForSendingPageRouteArgs>(
          orElse: () => const WaitForSendingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i71.WaitForSendingPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i72.PasswordSettingPage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              loginToken: args.loginToken));
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i75.MaterialPageX<String>(
          routeData: routeData,
          child: _i73.SearchIndexPage(
              key: args.key, getKeyWorkResult: args.getKeyWorkResult));
    },
    ChangeNickNamePageRoute.name: (routeData) {
      return _i75.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i74.ChangeNickNamePage());
    }
  };

  @override
  List<_i75.RouteConfig> get routes => [
        _i75.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i75.RouteConfig(TypeDetailPageRoute.name, path: '/typeDetailPage'),
        _i75.RouteConfig(DemoSearchEnterPageRoute.name,
            path: '/demo/demoSearchEnter'),
        _i75.RouteConfig(DemoSearchKeyWordPageRoute.name,
            path: '/demo/demoSearchKeyword'),
        _i75.RouteConfig(DemoCustomTabBarPageRoute.name,
            path: '/demo/demoCustomTabBar'),
        _i75.RouteConfig(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage'),
        _i75.RouteConfig(DemoTabAppBarPageRoute.name,
            path: '/demo/demoTabAppBarPage'),
        _i75.RouteConfig(DemoNetImagePageRoute.name,
            path: '/demo/demoNetImagePage'),
        _i75.RouteConfig(DemoScreenRotateRoute.name,
            path: '/demo/demoScreenRotate'),
        _i75.RouteConfig(DemoShowGifPageRoute.name,
            path: '/demo/demoShowGifPage'),
        _i75.RouteConfig(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage'),
        _i75.RouteConfig(DemoIntlPageRoute.name, path: '/demo/demoIntlPage'),
        _i75.RouteConfig(DemoPlaceholderPageRoute.name,
            path: '/demo/demoPlaceholderPage'),
        _i75.RouteConfig(LoginRoute.name, path: '/login'),
        _i75.RouteConfig(LoginByPasswordPageRoute.name,
            path: '/loginByPassword'),
        _i75.RouteConfig(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant', guards: [authGuard]),
        _i75.RouteConfig(SteamToSellPageRoute.name,
            path: 'stocks/steam', guards: [authGuard]),
        _i75.RouteConfig(ConfirmPricePageRoute.name,
            path: 'stocks/steam/sell/confirm', guards: [authGuard]),
        _i75.RouteConfig(SellingStockPageRoute.name,
            path: 'stocks/selling', guards: [authGuard]),
        _i75.RouteConfig(StocksManagerPageRoute.name,
            path: 'stocks/manager', guards: [authGuard]),
        _i75.RouteConfig(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify', guards: [authGuard]),
        _i75.RouteConfig(ShopSettingPageRoute.name, path: 'shop/setting'),
        _i75.RouteConfig(OrderDetailPageRoute.name, path: 'orders/:id'),
        _i75.RouteConfig(OrdersWantReceivingPageRoute.name,
            path: 'orders/want/receive'),
        _i75.RouteConfig(SystemSettingPageRoute.name,
            path: '/my/settings', guards: [authGuard]),
        _i75.RouteConfig(AccountSettingPageRoute.name,
            path: '/accountSettings'),
        _i75.RouteConfig(SettingPushPageRoute.name,
            path: '/settings/SettingPushPage', guards: [authGuard]),
        _i75.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i75.RouteConfig(BindPhonePageRoute.name,
            path: '/my/bindPhone', guards: [authGuard]),
        _i75.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i75.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i75.RouteConfig(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView'),
        _i75.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i75.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i75.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i75.RouteConfig(MyselfRoute.name,
            path: '/myself', guards: [authGuard]),
        _i75.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i75.RouteConfig(SignUpPageRoute.name, path: '/signup'),
        _i75.RouteConfig(GuideOnePageRoute.name, path: '/guideOne'),
        _i75.RouteConfig(GuideTwoPageRoute.name, path: '/guideTwo'),
        _i75.RouteConfig(SteamInfoPageRoute.name,
            path: '/steamInfo', guards: [authGuard]),
        _i75.RouteConfig(LevelDetailsRoute.name,
            path: '/levelDetails/levelDetails', guards: [authGuard]),
        _i75.RouteConfig(SecondaryDetailsRoute.name,
            path: '/levelDetails/secondaryDetails', guards: [authGuard]),
        _i75.RouteConfig(OrderbyRoute.name,
            path: '/orderby/index', guards: [authGuard]),
        _i75.RouteConfig(WalletChargeLogPageRoute.name,
            path: '/my/wallet/charge', guards: [authGuard]),
        _i75.RouteConfig(WalletFlowLogPageRoute.name,
            path: '/my/wallet/flow', guards: [authGuard]),
        _i75.RouteConfig(CollectionPageRoute.name,
            path: '/my/follow', guards: [authGuard]),
        _i75.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i75.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i75.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i75.RouteConfig(SellsPageRoute.name,
            path: '/my/sells', guards: [authGuard]),
        _i75.RouteConfig(SellSendingPageRoute.name,
            path: '/my/sell/sending', guards: [authGuard]),
        _i75.RouteConfig(SellingPageRoute.name,
            path: '/my/sell/ing', guards: [authGuard]),
        _i75.RouteConfig(SellLogPageRoute.name,
            path: '/my/sell/log', guards: [authGuard]),
        _i75.RouteConfig(SaleRecordRoute.name,
            path: '/my/sale/record', guards: [authGuard]),
        _i75.RouteConfig(WantTabsPageRoute.name,
            path: '/my/want/tabs', guards: [authGuard]),
        _i75.RouteConfig(WantRecvPageRoute.name,
            path: '/my/want/recv', guards: [authGuard]),
        _i75.RouteConfig(WantingPageRoute.name,
            path: '/my/want/ing', guards: [authGuard]),
        _i75.RouteConfig(WantDetailRoute.name,
            path: '/my/want/detail', guards: [authGuard]),
        _i75.RouteConfig(WantLaunchPageRoute.name,
            path: '/my/want/launch', guards: [authGuard]),
        _i75.RouteConfig(WantLogPageRoute.name,
            path: '/my/want/log', guards: [authGuard]),
        _i75.RouteConfig(IdentificationPageRoute.name,
            path: '/settings/identification'),
        _i75.RouteConfig(SteamSettingPageRoute.name,
            path: '/settings/steam', guards: [authGuard]),
        _i75.RouteConfig(TradeURLPageRoute.name,
            path: '/settings/steam/url', guards: [authGuard]),
        _i75.RouteConfig(ApiKeyPageRoute.name,
            path: '/settings/steam/api', guards: [authGuard]),
        _i75.RouteConfig(StoreSettingPageRoute.name,
            path: '/settings/store', guards: [authGuard]),
        _i75.RouteConfig(MsgSettingPageRoute.name,
            path: '/settings/msg', guards: [authGuard]),
        _i75.RouteConfig(SafePageRoute.name,
            path: '/settings/safe', guards: [authGuard]),
        _i75.RouteConfig(WechatPageRoute.name,
            path: '/settings/wechat', guards: [authGuard]),
        _i75.RouteConfig(SellerPageRoute.name,
            path: '/settings/seller', guards: [authGuard]),
        _i75.RouteConfig(VerifyCodePageRoute.name, path: '/verifycode'),
        _i75.RouteConfig(WaitForSendingPageRoute.name, path: 'stocks/waiting'),
        _i75.RouteConfig(PasswordSettingPageRoute.name,
            path: '/passwordSetting'),
        _i75.RouteConfig(SearchIndexPageRoute.name, path: '/searchIndexPage'),
        _i75.RouteConfig(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage')
      ];
}

/// generated route for
/// [_i1.TypeDetailPage]
class TypeDetailPageRoute extends _i75.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({_i76.Key? key, required String shortcutsValue})
      : super(TypeDetailPageRoute.name,
            path: '/typeDetailPage',
            args: TypeDetailPageRouteArgs(
                key: key, shortcutsValue: shortcutsValue));

  static const String name = 'TypeDetailPageRoute';
}

class TypeDetailPageRouteArgs {
  const TypeDetailPageRouteArgs({this.key, required this.shortcutsValue});

  final _i76.Key? key;

  final String shortcutsValue;

  @override
  String toString() {
    return 'TypeDetailPageRouteArgs{key: $key, shortcutsValue: $shortcutsValue}';
  }
}

/// generated route for
/// [_i2.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i75.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(DemoSearchEnterPageRoute.name, path: '/demo/demoSearchEnter');

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i3.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i75.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(DemoSearchKeyWordPageRoute.name, path: '/demo/demoSearchKeyword');

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i4.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i75.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(DemoCustomTabBarPageRoute.name, path: '/demo/demoCustomTabBar');

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i5.AppDialogDemoPage]
class AppDialogDemoPageRoute
    extends _i75.PageRouteInfo<AppDialogDemoPageRouteArgs> {
  AppDialogDemoPageRoute({_i76.Key? key})
      : super(AppDialogDemoPageRoute.name,
            path: '/demo/appDialogPage',
            args: AppDialogDemoPageRouteArgs(key: key));

  static const String name = 'AppDialogDemoPageRoute';
}

class AppDialogDemoPageRouteArgs {
  const AppDialogDemoPageRouteArgs({this.key});

  final _i76.Key? key;

  @override
  String toString() {
    return 'AppDialogDemoPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i6.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i75.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(DemoTabAppBarPageRoute.name, path: '/demo/demoTabAppBarPage');

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i7.DemoNetImagePage]
class DemoNetImagePageRoute extends _i75.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(DemoNetImagePageRoute.name, path: '/demo/demoNetImagePage');

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i8.DemoScreenRotate]
class DemoScreenRotateRoute extends _i75.PageRouteInfo<void> {
  const DemoScreenRotateRoute()
      : super(DemoScreenRotateRoute.name, path: '/demo/demoScreenRotate');

  static const String name = 'DemoScreenRotateRoute';
}

/// generated route for
/// [_i9.DemoShowGifPage]
class DemoShowGifPageRoute extends _i75.PageRouteInfo<void> {
  const DemoShowGifPageRoute()
      : super(DemoShowGifPageRoute.name, path: '/demo/demoShowGifPage');

  static const String name = 'DemoShowGifPageRoute';
}

/// generated route for
/// [_i10.DemoSliverAppBarPage]
class DemoSliverAppBarPageRoute extends _i75.PageRouteInfo<void> {
  const DemoSliverAppBarPageRoute()
      : super(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage');

  static const String name = 'DemoSliverAppBarPageRoute';
}

/// generated route for
/// [_i11.DemoIntlPage]
class DemoIntlPageRoute extends _i75.PageRouteInfo<void> {
  const DemoIntlPageRoute()
      : super(DemoIntlPageRoute.name, path: '/demo/demoIntlPage');

  static const String name = 'DemoIntlPageRoute';
}

/// generated route for
/// [_i12.DemoPlaceholderPage]
class DemoPlaceholderPageRoute extends _i75.PageRouteInfo<void> {
  const DemoPlaceholderPageRoute()
      : super(DemoPlaceholderPageRoute.name, path: '/demo/demoPlaceholderPage');

  static const String name = 'DemoPlaceholderPageRoute';
}

/// generated route for
/// [_i13.Login]
class LoginRoute extends _i75.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i76.Key? key, void Function({_i78.Account? user})? onResult})
      : super(LoginRoute.name,
            path: '/login', args: LoginRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.onResult});

  final _i76.Key? key;

  final void Function({_i78.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i14.LoginByPasswordPage]
class LoginByPasswordPageRoute
    extends _i75.PageRouteInfo<LoginByPasswordPageRouteArgs> {
  LoginByPasswordPageRoute(
      {_i76.Key? key, void Function({_i78.Account? user})? onResult})
      : super(LoginByPasswordPageRoute.name,
            path: '/loginByPassword',
            args: LoginByPasswordPageRouteArgs(key: key, onResult: onResult));

  static const String name = 'LoginByPasswordPageRoute';
}

class LoginByPasswordPageRouteArgs {
  const LoginByPasswordPageRouteArgs({this.key, this.onResult});

  final _i76.Key? key;

  final void Function({_i78.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginByPasswordPageRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i15.TransactionQuotationAssistantPage]
class TransactionQuotationAssistantPageRoute
    extends _i75.PageRouteInfo<TransactionQuotationAssistantPageRouteArgs> {
  TransactionQuotationAssistantPageRoute({_i76.Key? key, dynamic params})
      : super(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant',
            args: TransactionQuotationAssistantPageRouteArgs(
                key: key, params: params));

  static const String name = 'TransactionQuotationAssistantPageRoute';
}

class TransactionQuotationAssistantPageRouteArgs {
  const TransactionQuotationAssistantPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TransactionQuotationAssistantPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i16.SteamToSellPage]
class SteamToSellPageRoute extends _i75.PageRouteInfo<void> {
  const SteamToSellPageRoute()
      : super(SteamToSellPageRoute.name, path: 'stocks/steam');

  static const String name = 'SteamToSellPageRoute';
}

/// generated route for
/// [_i17.ConfirmPricePage]
class ConfirmPricePageRoute
    extends _i75.PageRouteInfo<ConfirmPricePageRouteArgs> {
  ConfirmPricePageRoute(
      {_i76.Key? key,
      required List<_i79.ModifyPriceStockDate> items,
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

  final _i76.Key? key;

  final List<_i79.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ConfirmPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i18.SellingStockPage]
class SellingStockPageRoute
    extends _i75.PageRouteInfo<SellingStockPageRouteArgs> {
  SellingStockPageRoute({_i76.Key? key, bool enableNavigationBar = false})
      : super(SellingStockPageRoute.name,
            path: 'stocks/selling',
            args: SellingStockPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'SellingStockPageRoute';
}

class SellingStockPageRouteArgs {
  const SellingStockPageRouteArgs({this.key, this.enableNavigationBar = false});

  final _i76.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SellingStockPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i19.StocksManagerPage]
class StocksManagerPageRoute
    extends _i75.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute(
      {_i76.Key? key,
      _i19.StocksManagerPageTab defaultTab = _i19.StocksManagerPageTab.selling})
      : super(StocksManagerPageRoute.name,
            path: 'stocks/manager',
            args: StocksManagerPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs(
      {this.key, this.defaultTab = _i19.StocksManagerPageTab.selling});

  final _i76.Key? key;

  final _i19.StocksManagerPageTab defaultTab;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i20.ModifyPricePage]
class ModifyPricePageRoute
    extends _i75.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute(
      {_i76.Key? key,
      required List<_i79.ModifyPriceStockDate> items,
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

  final _i76.Key? key;

  final List<_i79.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i21.ShopSettingPage]
class ShopSettingPageRoute extends _i75.PageRouteInfo<void> {
  const ShopSettingPageRoute()
      : super(ShopSettingPageRoute.name, path: 'shop/setting');

  static const String name = 'ShopSettingPageRoute';
}

/// generated route for
/// [_i22.OrderDetailPage]
class OrderDetailPageRoute
    extends _i75.PageRouteInfo<OrderDetailPageRouteArgs> {
  OrderDetailPageRoute({_i76.Key? key, required String orderId})
      : super(OrderDetailPageRoute.name,
            path: 'orders/:id',
            args: OrderDetailPageRouteArgs(key: key, orderId: orderId),
            rawPathParams: {'id': orderId});

  static const String name = 'OrderDetailPageRoute';
}

class OrderDetailPageRouteArgs {
  const OrderDetailPageRouteArgs({this.key, required this.orderId});

  final _i76.Key? key;

  final String orderId;

  @override
  String toString() {
    return 'OrderDetailPageRouteArgs{key: $key, orderId: $orderId}';
  }
}

/// generated route for
/// [_i23.OrdersWantReceivingPage]
class OrdersWantReceivingPageRoute extends _i75.PageRouteInfo<void> {
  const OrdersWantReceivingPageRoute()
      : super(OrdersWantReceivingPageRoute.name, path: 'orders/want/receive');

  static const String name = 'OrdersWantReceivingPageRoute';
}

/// generated route for
/// [_i24.SystemSettingPage]
class SystemSettingPageRoute
    extends _i75.PageRouteInfo<SystemSettingPageRouteArgs> {
  SystemSettingPageRoute({_i76.Key? key})
      : super(SystemSettingPageRoute.name,
            path: '/my/settings', args: SystemSettingPageRouteArgs(key: key));

  static const String name = 'SystemSettingPageRoute';
}

class SystemSettingPageRouteArgs {
  const SystemSettingPageRouteArgs({this.key});

  final _i76.Key? key;

  @override
  String toString() {
    return 'SystemSettingPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i25.AccountSettingPage]
class AccountSettingPageRoute extends _i75.PageRouteInfo<void> {
  const AccountSettingPageRoute()
      : super(AccountSettingPageRoute.name, path: '/accountSettings');

  static const String name = 'AccountSettingPageRoute';
}

/// generated route for
/// [_i26.SettingPushPage]
class SettingPushPageRoute extends _i75.PageRouteInfo<void> {
  const SettingPushPageRoute()
      : super(SettingPushPageRoute.name, path: '/settings/SettingPushPage');

  static const String name = 'SettingPushPageRoute';
}

/// generated route for
/// [_i27.AboutPage]
class AboutPageRoute extends _i75.PageRouteInfo<void> {
  const AboutPageRoute()
      : super(AboutPageRoute.name, path: '/myself/settings/about');

  static const String name = 'AboutPageRoute';
}

/// generated route for
/// [_i28.BindPhonePage]
class BindPhonePageRoute extends _i75.PageRouteInfo<BindPhonePageRouteArgs> {
  BindPhonePageRoute({_i76.Key? key, dynamic params})
      : super(BindPhonePageRoute.name,
            path: '/my/bindPhone',
            args: BindPhonePageRouteArgs(key: key, params: params));

  static const String name = 'BindPhonePageRoute';
}

class BindPhonePageRouteArgs {
  const BindPhonePageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BindPhonePageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i29.AppMain]
class AppMainRoute extends _i75.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i76.Key? key, int initIndex = 0})
      : super(AppMainRoute.name,
            path: '/appMain',
            args: AppMainRouteArgs(key: key, initIndex: initIndex));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.initIndex = 0});

  final _i76.Key? key;

  final int initIndex;

  @override
  String toString() {
    return 'AppMainRouteArgs{key: $key, initIndex: $initIndex}';
  }
}

/// generated route for
/// [_i30.WebViewPage]
class WebViewPageRoute extends _i75.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i80.WebViewCookie>? initialCookies,
      _i76.Key? key})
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

  final _i76.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i31.InvisibleWebViewPage]
class InvisibleWebViewPageRoute
    extends _i75.PageRouteInfo<InvisibleWebViewPageRouteArgs> {
  InvisibleWebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      required List<_i80.WebViewCookie>? initialCookies,
      _i76.Key? key})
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

  final _i76.Key? key;

  @override
  String toString() {
    return 'InvisibleWebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i32.SplashPage]
class SplashPageRoute extends _i75.PageRouteInfo<void> {
  const SplashPageRoute() : super(SplashPageRoute.name, path: '/splashPage');

  static const String name = 'SplashPageRoute';
}

/// generated route for
/// [_i33.HelpCenter]
class HelpCenterRoute extends _i75.PageRouteInfo<void> {
  const HelpCenterRoute() : super(HelpCenterRoute.name, path: '/help');

  static const String name = 'HelpCenterRoute';
}

/// generated route for
/// [_i34.HelpDetail]
class HelpDetailRoute extends _i75.PageRouteInfo<HelpDetailRouteArgs> {
  HelpDetailRoute({_i76.Key? key, required int idx})
      : super(HelpDetailRoute.name,
            path: '/help/detail',
            args: HelpDetailRouteArgs(key: key, idx: idx));

  static const String name = 'HelpDetailRoute';
}

class HelpDetailRouteArgs {
  const HelpDetailRouteArgs({this.key, required this.idx});

  final _i76.Key? key;

  final int idx;

  @override
  String toString() {
    return 'HelpDetailRouteArgs{key: $key, idx: $idx}';
  }
}

/// generated route for
/// [_i35.Myself]
class MyselfRoute extends _i75.PageRouteInfo<void> {
  const MyselfRoute() : super(MyselfRoute.name, path: '/myself');

  static const String name = 'MyselfRoute';
}

/// generated route for
/// [_i36.WalletPage]
class WalletPageRoute extends _i75.PageRouteInfo<WalletPageRouteArgs> {
  WalletPageRoute({_i76.Key? key, dynamic params})
      : super(WalletPageRoute.name,
            path: '/my/wallet',
            args: WalletPageRouteArgs(key: key, params: params));

  static const String name = 'WalletPageRoute';
}

class WalletPageRouteArgs {
  const WalletPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WalletPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i37.SignUpPage]
class SignUpPageRoute extends _i75.PageRouteInfo<SignUpPageRouteArgs> {
  SignUpPageRoute(
      {required _i78.PackAccountRegedit? accountInfo,
      _i76.Key? key,
      dynamic params})
      : super(SignUpPageRoute.name,
            path: '/signup',
            args: SignUpPageRouteArgs(
                accountInfo: accountInfo, key: key, params: params),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SignUpPageRoute';
}

class SignUpPageRouteArgs {
  const SignUpPageRouteArgs({required this.accountInfo, this.key, this.params});

  final _i78.PackAccountRegedit? accountInfo;

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SignUpPageRouteArgs{accountInfo: $accountInfo, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i38.GuideOnePage]
class GuideOnePageRoute extends _i75.PageRouteInfo<GuideOnePageRouteArgs> {
  GuideOnePageRoute({_i76.Key? key, dynamic params})
      : super(GuideOnePageRoute.name,
            path: '/guideOne',
            args: GuideOnePageRouteArgs(key: key, params: params));

  static const String name = 'GuideOnePageRoute';
}

class GuideOnePageRouteArgs {
  const GuideOnePageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'GuideOnePageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i39.GuideTwoPage]
class GuideTwoPageRoute extends _i75.PageRouteInfo<GuideTwoPageRouteArgs> {
  GuideTwoPageRoute({_i76.Key? key, dynamic params})
      : super(GuideTwoPageRoute.name,
            path: '/guideTwo',
            args: GuideTwoPageRouteArgs(key: key, params: params));

  static const String name = 'GuideTwoPageRoute';
}

class GuideTwoPageRouteArgs {
  const GuideTwoPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'GuideTwoPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i40.SteamInfoPage]
class SteamInfoPageRoute extends _i75.PageRouteInfo<SteamInfoPageRouteArgs> {
  SteamInfoPageRoute(
      {required _i78.PackAccountRegedit? accountInfo,
      _i76.Key? key,
      dynamic params})
      : super(SteamInfoPageRoute.name,
            path: '/steamInfo',
            args: SteamInfoPageRouteArgs(
                accountInfo: accountInfo, key: key, params: params),
            rawQueryParams: {'accountInfo': accountInfo});

  static const String name = 'SteamInfoPageRoute';
}

class SteamInfoPageRouteArgs {
  const SteamInfoPageRouteArgs(
      {required this.accountInfo, this.key, this.params});

  final _i78.PackAccountRegedit? accountInfo;

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamInfoPageRouteArgs{accountInfo: $accountInfo, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i41.LevelDetails]
class LevelDetailsRoute extends _i75.PageRouteInfo<LevelDetailsRouteArgs> {
  LevelDetailsRoute(
      {_i76.Key? key, required String marketHashName, required int itemId})
      : super(LevelDetailsRoute.name,
            path: '/levelDetails/levelDetails',
            args: LevelDetailsRouteArgs(
                key: key, marketHashName: marketHashName, itemId: itemId));

  static const String name = 'LevelDetailsRoute';
}

class LevelDetailsRouteArgs {
  const LevelDetailsRouteArgs(
      {this.key, required this.marketHashName, required this.itemId});

  final _i76.Key? key;

  final String marketHashName;

  final int itemId;

  @override
  String toString() {
    return 'LevelDetailsRouteArgs{key: $key, marketHashName: $marketHashName, itemId: $itemId}';
  }
}

/// generated route for
/// [_i42.SecondaryDetails]
class SecondaryDetailsRoute
    extends _i75.PageRouteInfo<SecondaryDetailsRouteArgs> {
  SecondaryDetailsRoute({_i76.Key? key, required int goodsId})
      : super(SecondaryDetailsRoute.name,
            path: '/levelDetails/secondaryDetails',
            args: SecondaryDetailsRouteArgs(key: key, goodsId: goodsId));

  static const String name = 'SecondaryDetailsRoute';
}

class SecondaryDetailsRouteArgs {
  const SecondaryDetailsRouteArgs({this.key, required this.goodsId});

  final _i76.Key? key;

  final int goodsId;

  @override
  String toString() {
    return 'SecondaryDetailsRouteArgs{key: $key, goodsId: $goodsId}';
  }
}

/// generated route for
/// [_i43.Orderby]
class OrderbyRoute extends _i75.PageRouteInfo<OrderbyRouteArgs> {
  OrderbyRoute({_i76.Key? key, required int? itemId})
      : super(OrderbyRoute.name,
            path: '/orderby/index',
            args: OrderbyRouteArgs(key: key, itemId: itemId));

  static const String name = 'OrderbyRoute';
}

class OrderbyRouteArgs {
  const OrderbyRouteArgs({this.key, required this.itemId});

  final _i76.Key? key;

  final int? itemId;

  @override
  String toString() {
    return 'OrderbyRouteArgs{key: $key, itemId: $itemId}';
  }
}

/// generated route for
/// [_i44.WalletChargeLogPage]
class WalletChargeLogPageRoute extends _i75.PageRouteInfo<void> {
  const WalletChargeLogPageRoute()
      : super(WalletChargeLogPageRoute.name, path: '/my/wallet/charge');

  static const String name = 'WalletChargeLogPageRoute';
}

/// generated route for
/// [_i45.WalletFlowLogPage]
class WalletFlowLogPageRoute extends _i75.PageRouteInfo<void> {
  const WalletFlowLogPageRoute()
      : super(WalletFlowLogPageRoute.name, path: '/my/wallet/flow');

  static const String name = 'WalletFlowLogPageRoute';
}

/// generated route for
/// [_i46.CollectionPage]
class CollectionPageRoute extends _i75.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute(
      {_i76.Key? key, required _i46.CollectionType collectionType})
      : super(CollectionPageRoute.name,
            path: '/my/follow',
            args: CollectionPageRouteArgs(
                key: key, collectionType: collectionType));

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({this.key, required this.collectionType});

  final _i76.Key? key;

  final _i46.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i47.MessagesPage]
class MessagesPageRoute extends _i75.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i76.Key? key, _i47.MessageType? messageType})
      : super(MessagesPageRoute.name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, messageType: messageType));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.messageType});

  final _i76.Key? key;

  final _i47.MessageType? messageType;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, messageType: $messageType}';
  }
}

/// generated route for
/// [_i48.BuyPayPage]
class BuyPayPageRoute extends _i75.PageRouteInfo<BuyPayPageRouteArgs> {
  BuyPayPageRoute({_i76.Key? key, dynamic params})
      : super(BuyPayPageRoute.name,
            path: '/my/buy/pay',
            args: BuyPayPageRouteArgs(key: key, params: params));

  static const String name = 'BuyPayPageRoute';
}

class BuyPayPageRouteArgs {
  const BuyPayPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyPayPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i49.BuyLogPage]
class BuyLogPageRoute extends _i75.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute(
      {_i76.Key? key,
      required bool orderBySell,
      required _i81.OrderStatusEnum orderFilterType})
      : super(BuyLogPageRoute.name,
            path: '/my/buy/log',
            args: BuyLogPageRouteArgs(
                key: key,
                orderBySell: orderBySell,
                orderFilterType: orderFilterType));

  static const String name = 'BuyLogPageRoute';
}

class BuyLogPageRouteArgs {
  const BuyLogPageRouteArgs(
      {this.key, required this.orderBySell, required this.orderFilterType});

  final _i76.Key? key;

  final bool orderBySell;

  final _i81.OrderStatusEnum orderFilterType;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, orderBySell: $orderBySell, orderFilterType: $orderFilterType}';
  }
}

/// generated route for
/// [_i50.SellsPage]
class SellsPageRoute extends _i75.PageRouteInfo<SellsPageRouteArgs> {
  SellsPageRoute({_i76.Key? key, dynamic params})
      : super(SellsPageRoute.name,
            path: '/my/sells',
            args: SellsPageRouteArgs(key: key, params: params));

  static const String name = 'SellsPageRoute';
}

class SellsPageRouteArgs {
  const SellsPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellsPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i51.SellSendingPage]
class SellSendingPageRoute
    extends _i75.PageRouteInfo<SellSendingPageRouteArgs> {
  SellSendingPageRoute({_i76.Key? key, dynamic params})
      : super(SellSendingPageRoute.name,
            path: '/my/sell/sending',
            args: SellSendingPageRouteArgs(key: key, params: params));

  static const String name = 'SellSendingPageRoute';
}

class SellSendingPageRouteArgs {
  const SellSendingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellSendingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i52.SellingPage]
class SellingPageRoute extends _i75.PageRouteInfo<SellingPageRouteArgs> {
  SellingPageRoute({_i76.Key? key, dynamic params})
      : super(SellingPageRoute.name,
            path: '/my/sell/ing',
            args: SellingPageRouteArgs(key: key, params: params));

  static const String name = 'SellingPageRoute';
}

class SellingPageRouteArgs {
  const SellingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i53.SellLogPage]
class SellLogPageRoute extends _i75.PageRouteInfo<SellLogPageRouteArgs> {
  SellLogPageRoute({_i76.Key? key, dynamic params})
      : super(SellLogPageRoute.name,
            path: '/my/sell/log',
            args: SellLogPageRouteArgs(key: key, params: params));

  static const String name = 'SellLogPageRoute';
}

class SellLogPageRouteArgs {
  const SellLogPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i54.SaleRecord]
class SaleRecordRoute extends _i75.PageRouteInfo<void> {
  const SaleRecordRoute()
      : super(SaleRecordRoute.name, path: '/my/sale/record');

  static const String name = 'SaleRecordRoute';
}

/// generated route for
/// [_i55.WantTabsPage]
class WantTabsPageRoute extends _i75.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute(
      {_i76.Key? key,
      _i55.WantTabsPageTab defaultTab = _i55.WantTabsPageTab.launch})
      : super(WantTabsPageRoute.name,
            path: '/my/want/tabs',
            args: WantTabsPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs(
      {this.key, this.defaultTab = _i55.WantTabsPageTab.launch});

  final _i76.Key? key;

  final _i55.WantTabsPageTab defaultTab;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i56.WantRecvPage]
class WantRecvPageRoute extends _i75.PageRouteInfo<WantRecvPageRouteArgs> {
  WantRecvPageRoute({_i76.Key? key, dynamic params})
      : super(WantRecvPageRoute.name,
            path: '/my/want/recv',
            args: WantRecvPageRouteArgs(key: key, params: params));

  static const String name = 'WantRecvPageRoute';
}

class WantRecvPageRouteArgs {
  const WantRecvPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantRecvPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i57.WantingPage]
class WantingPageRoute extends _i75.PageRouteInfo<WantingPageRouteArgs> {
  WantingPageRoute({_i76.Key? key, dynamic params})
      : super(WantingPageRoute.name,
            path: '/my/want/ing',
            args: WantingPageRouteArgs(key: key, params: params));

  static const String name = 'WantingPageRoute';
}

class WantingPageRouteArgs {
  const WantingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i58.WantDetail]
class WantDetailRoute extends _i75.PageRouteInfo<WantDetailRouteArgs> {
  WantDetailRoute({_i76.Key? key, required _i78.Wanted item})
      : super(WantDetailRoute.name,
            path: '/my/want/detail',
            args: WantDetailRouteArgs(key: key, item: item));

  static const String name = 'WantDetailRoute';
}

class WantDetailRouteArgs {
  const WantDetailRouteArgs({this.key, required this.item});

  final _i76.Key? key;

  final _i78.Wanted item;

  @override
  String toString() {
    return 'WantDetailRouteArgs{key: $key, item: $item}';
  }
}

/// generated route for
/// [_i59.WantLaunchPage]
class WantLaunchPageRoute extends _i75.PageRouteInfo<WantLaunchPageRouteArgs> {
  WantLaunchPageRoute({_i76.Key? key, dynamic params})
      : super(WantLaunchPageRoute.name,
            path: '/my/want/launch',
            args: WantLaunchPageRouteArgs(key: key, params: params));

  static const String name = 'WantLaunchPageRoute';
}

class WantLaunchPageRouteArgs {
  const WantLaunchPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLaunchPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i60.WantLogPage]
class WantLogPageRoute extends _i75.PageRouteInfo<WantLogPageRouteArgs> {
  WantLogPageRoute({_i76.Key? key, dynamic params})
      : super(WantLogPageRoute.name,
            path: '/my/want/log',
            args: WantLogPageRouteArgs(key: key, params: params));

  static const String name = 'WantLogPageRoute';
}

class WantLogPageRouteArgs {
  const WantLogPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i61.IdentificationPage]
class IdentificationPageRoute
    extends _i75.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i76.Key? key, required bool params})
      : super(IdentificationPageRoute.name,
            path: '/settings/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, required this.params});

  final _i76.Key? key;

  final bool params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i62.SteamSettingPage]
class SteamSettingPageRoute
    extends _i75.PageRouteInfo<SteamSettingPageRouteArgs> {
  SteamSettingPageRoute({_i76.Key? key, dynamic params})
      : super(SteamSettingPageRoute.name,
            path: '/settings/steam',
            args: SteamSettingPageRouteArgs(key: key, params: params));

  static const String name = 'SteamSettingPageRoute';
}

class SteamSettingPageRouteArgs {
  const SteamSettingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i63.TradeURLPage]
class TradeURLPageRoute extends _i75.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({required String? url, _i76.Key? key, dynamic params})
      : super(TradeURLPageRoute.name,
            path: '/settings/steam/url',
            args: TradeURLPageRouteArgs(url: url, key: key, params: params),
            rawQueryParams: {'url': url});

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({required this.url, this.key, this.params});

  final String? url;

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i64.ApiKeyPage]
class ApiKeyPageRoute extends _i75.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({required String? apiKey, _i76.Key? key, dynamic params})
      : super(ApiKeyPageRoute.name,
            path: '/settings/steam/api',
            args: ApiKeyPageRouteArgs(apiKey: apiKey, key: key, params: params),
            rawQueryParams: {'api_key': apiKey});

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({required this.apiKey, this.key, this.params});

  final String? apiKey;

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{apiKey: $apiKey, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i65.StoreSettingPage]
class StoreSettingPageRoute
    extends _i75.PageRouteInfo<StoreSettingPageRouteArgs> {
  StoreSettingPageRoute({_i76.Key? key, dynamic params})
      : super(StoreSettingPageRoute.name,
            path: '/settings/store',
            args: StoreSettingPageRouteArgs(key: key, params: params));

  static const String name = 'StoreSettingPageRoute';
}

class StoreSettingPageRouteArgs {
  const StoreSettingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'StoreSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i66.MsgSettingPage]
class MsgSettingPageRoute extends _i75.PageRouteInfo<MsgSettingPageRouteArgs> {
  MsgSettingPageRoute({_i76.Key? key, dynamic params})
      : super(MsgSettingPageRoute.name,
            path: '/settings/msg',
            args: MsgSettingPageRouteArgs(key: key, params: params));

  static const String name = 'MsgSettingPageRoute';
}

class MsgSettingPageRouteArgs {
  const MsgSettingPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MsgSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i67.SafePage]
class SafePageRoute extends _i75.PageRouteInfo<void> {
  const SafePageRoute() : super(SafePageRoute.name, path: '/settings/safe');

  static const String name = 'SafePageRoute';
}

/// generated route for
/// [_i68.WechatPage]
class WechatPageRoute extends _i75.PageRouteInfo<WechatPageRouteArgs> {
  WechatPageRoute({_i76.Key? key, dynamic params})
      : super(WechatPageRoute.name,
            path: '/settings/wechat',
            args: WechatPageRouteArgs(key: key, params: params));

  static const String name = 'WechatPageRoute';
}

class WechatPageRouteArgs {
  const WechatPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WechatPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i69.SellerPage]
class SellerPageRoute extends _i75.PageRouteInfo<SellerPageRouteArgs> {
  SellerPageRoute({_i76.Key? key, dynamic params})
      : super(SellerPageRoute.name,
            path: '/settings/seller',
            args: SellerPageRouteArgs(key: key, params: params));

  static const String name = 'SellerPageRoute';
}

class SellerPageRouteArgs {
  const SellerPageRouteArgs({this.key, this.params});

  final _i76.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellerPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i70.VerifyCodePage]
class VerifyCodePageRoute extends _i75.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute(
      {_i76.Key? key,
      required String phoneNumber,
      void Function({_i78.Account? user})? onResult})
      : super(VerifyCodePageRoute.name,
            path: '/verifycode',
            args: VerifyCodePageRouteArgs(
                key: key, phoneNumber: phoneNumber, onResult: onResult));

  static const String name = 'VerifyCodePageRoute';
}

class VerifyCodePageRouteArgs {
  const VerifyCodePageRouteArgs(
      {this.key, required this.phoneNumber, this.onResult});

  final _i76.Key? key;

  final String phoneNumber;

  final void Function({_i78.Account? user})? onResult;

  @override
  String toString() {
    return 'VerifyCodePageRouteArgs{key: $key, phoneNumber: $phoneNumber, onResult: $onResult}';
  }
}

/// generated route for
/// [_i71.WaitForSendingPage]
class WaitForSendingPageRoute
    extends _i75.PageRouteInfo<WaitForSendingPageRouteArgs> {
  WaitForSendingPageRoute({_i76.Key? key, bool enableNavigationBar = false})
      : super(WaitForSendingPageRoute.name,
            path: 'stocks/waiting',
            args: WaitForSendingPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'WaitForSendingPageRoute';
}

class WaitForSendingPageRouteArgs {
  const WaitForSendingPageRouteArgs(
      {this.key, this.enableNavigationBar = false});

  final _i76.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'WaitForSendingPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i72.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i75.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute(
      {_i76.Key? key, String? phoneNumber, String? loginToken})
      : super(PasswordSettingPageRoute.name,
            path: '/passwordSetting',
            args: PasswordSettingPageRouteArgs(
                key: key, phoneNumber: phoneNumber, loginToken: loginToken));

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs(
      {this.key, this.phoneNumber, this.loginToken});

  final _i76.Key? key;

  final String? phoneNumber;

  final String? loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i73.SearchIndexPage]
class SearchIndexPageRoute
    extends _i75.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({_i76.Key? key, bool? getKeyWorkResult})
      : super(SearchIndexPageRoute.name,
            path: '/searchIndexPage',
            args: SearchIndexPageRouteArgs(
                key: key, getKeyWorkResult: getKeyWorkResult));

  static const String name = 'SearchIndexPageRoute';
}

class SearchIndexPageRouteArgs {
  const SearchIndexPageRouteArgs({this.key, this.getKeyWorkResult});

  final _i76.Key? key;

  final bool? getKeyWorkResult;

  @override
  String toString() {
    return 'SearchIndexPageRouteArgs{key: $key, getKeyWorkResult: $getKeyWorkResult}';
  }
}

/// generated route for
/// [_i74.ChangeNickNamePage]
class ChangeNickNamePageRoute extends _i75.PageRouteInfo<void> {
  const ChangeNickNamePageRoute()
      : super(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage');

  static const String name = 'ChangeNickNamePageRoute';
}
