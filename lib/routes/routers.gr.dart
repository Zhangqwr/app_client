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

import '../pages/AppMain/AppMain.dart' as _i28;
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
import '../pages/help/help_center.dart' as _i32;
import '../pages/help/help_detail.dart' as _i33;
import '../pages/levelDetails/levelDetails.dart' as _i40;
import '../pages/levelDetails/secondaryDetails.dart' as _i41;
import '../pages/Login/guide_one.dart' as _i37;
import '../pages/Login/guide_two.dart' as _i38;
import '../pages/Login/login.dart' as _i13;
import '../pages/Login/login_by_password.dart' as _i14;
import '../pages/Login/password_setting.dart' as _i71;
import '../pages/Login/sign_up.dart' as _i36;
import '../pages/Login/steam_info.dart' as _i39;
import '../pages/Login/verify_code.dart' as _i69;
import '../pages/market/type_detail_page.dart' as _i1;
import '../pages/myself/buy_log.dart' as _i48;
import '../pages/myself/buy_pay.dart' as _i47;
import '../pages/myself/collection_page.dart' as _i45;
import '../pages/myself/messages.dart' as _i46;
import '../pages/myself/myself.dart' as _i34;
import '../pages/myself/sale_record.dart' as _i53;
import '../pages/myself/sell_ing.dart' as _i51;
import '../pages/myself/sell_log.dart' as _i52;
import '../pages/myself/sell_sending.dart' as _i50;
import '../pages/myself/sells.dart' as _i49;
import '../pages/myself/setting_push.dart' as _i26;
import '../pages/myself/transaction_quotation_assistant.dart' as _i15;
import '../pages/myself/wallet.dart' as _i35;
import '../pages/myself/wallet_charge_log.dart' as _i43;
import '../pages/myself/wallet_flow_log.dart' as _i44;
import '../pages/myself/wanting.dart' as _i56;
import '../pages/order/detail/order_detail_page.dart' as _i22;
import '../pages/order/list/orders_want_receiving_page.dart' as _i23;
import '../pages/orderby/index.dart' as _i42;
import '../pages/search/search_index_page.dart' as _i72;
import '../pages/settings/about.dart' as _i27;
import '../pages/settings/account_setting.dart' as _i25;
import '../pages/settings/api_key.dart' as _i63;
import '../pages/settings/change_nickname.dart' as _i73;
import '../pages/settings/identification.dart' as _i60;
import '../pages/settings/msg_setting.dart' as _i65;
import '../pages/settings/safe_setting.dart' as _i66;
import '../pages/settings/seller.dart' as _i68;
import '../pages/settings/steam_setting.dart' as _i61;
import '../pages/settings/store_setting.dart' as _i64;
import '../pages/settings/system_setting.dart' as _i24;
import '../pages/settings/trade_url.dart' as _i62;
import '../pages/settings/wechat.dart' as _i67;
import '../pages/shop/shop_setting.dart' as _i21;
import '../pages/SplashPage/SplashPage.dart' as _i31;
import '../pages/stocks/confirm_price.dart' as _i17;
import '../pages/stocks/modify_price.dart' as _i20;
import '../pages/stocks/selling_stocks.dart' as _i18;
import '../pages/stocks/steam_to_sell.dart' as _i16;
import '../pages/stocks/stocks_manager.dart' as _i19;
import '../pages/stocks/wait_for_sending.dart' as _i70;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i78;
import '../pages/want/want_detail.dart' as _i57;
import '../pages/want/want_launch.dart' as _i58;
import '../pages/want/want_log.dart' as _i59;
import '../pages/want/want_recv.dart' as _i55;
import '../pages/want/want_tabs.dart' as _i54;
import '../widgets/app_dialog.dart' as _i5;
import '../widgets/invisible_webview_page.dart' as _i30;
import '../widgets/webview_page.dart' as _i29;
import 'routers.dart' as _i76;

class AppRouter extends _i74.RootStackRouter {
  AppRouter(
      {_i75.GlobalKey<_i75.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i76.AuthGuard authGuard;

  @override
  final Map<String, _i74.PageFactory> pagesMap = {
    TypeDetailPageRoute.name: (routeData) {
      final args = routeData.argsAs<TypeDetailPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.TypeDetailPage(
              key: args.key, shortcutsValue: args.shortcutsValue));
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i2.DemoSearchEnterPage());
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.DemoSearchKeyWordPage());
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i4.DemoCustomTabBarPage());
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.AppDialogDemoPage(key: args.key));
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.DemoTabAppBarPage());
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i7.DemoNetImagePage());
    },
    DemoScreenRotateRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i8.DemoScreenRotate());
    },
    DemoShowGifPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i9.DemoShowGifPage());
    },
    DemoSliverAppBarPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i10.DemoSliverAppBarPage());
    },
    DemoIntlPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i11.DemoIntlPage());
    },
    DemoPlaceholderPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i12.DemoPlaceholderPage());
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i13.Login(key: args.key, onResult: args.onResult));
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i14.LoginByPasswordPage(key: args.key, onResult: args.onResult));
    },
    TransactionQuotationAssistantPageRoute.name: (routeData) {
      final args = routeData.argsAs<TransactionQuotationAssistantPageRouteArgs>(
          orElse: () => const TransactionQuotationAssistantPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i15.TransactionQuotationAssistantPage(
              key: args.key, params: args.params));
    },
    SteamToSellPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamToSellPageRouteArgs>(
          orElse: () => const SteamToSellPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i16.SteamToSellPage(key: args.key));
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.ConfirmPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i18.SellingStockPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i19.StocksManagerPage(
              key: args.key, defaultTab: args.defaultTab));
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i20.ModifyPricePage(
              key: args.key, items: args.items, onSuccess: args.onSuccess));
    },
    ShopSettingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i21.ShopSettingPage());
    },
    OrderDetailPageRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<OrderDetailPageRouteArgs>(
          orElse: () =>
              OrderDetailPageRouteArgs(orderId: pathParams.getString('id')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i22.OrderDetailPage(key: args.key, orderId: args.orderId));
    },
    OrdersWantReceivingPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i23.OrdersWantReceivingPage());
    },
    SystemSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SystemSettingPageRouteArgs>(
          orElse: () => const SystemSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i24.SystemSettingPage(key: args.key));
    },
    AccountSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<AccountSettingPageRouteArgs>(
          orElse: () => const AccountSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i25.AccountSettingPage(key: args.key));
    },
    SettingPushPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i26.SettingPushPage());
    },
    AboutPageRoute.name: (routeData) {
      final args = routeData.argsAs<AboutPageRouteArgs>(
          orElse: () => const AboutPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i27.AboutPage(key: args.key));
    },
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i28.AppMain(key: args.key, params: args.params));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i29.WebViewPage(args.token, args.title, args.url,
              key: args.key));
    },
    InvisibleWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<InvisibleWebViewPageRouteArgs>(
          orElse: () => InvisibleWebViewPageRouteArgs(
              token: queryParams.optString('token'),
              title: queryParams.optString('title'),
              url: queryParams.optString('url')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i30.InvisibleWebViewPage(args.token, args.title, args.url,
              key: args.key));
    },
    SplashPageRoute.name: (routeData) {
      final args = routeData.argsAs<SplashPageRouteArgs>(
          orElse: () => const SplashPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i31.SplashPage(key: args.key));
    },
    HelpCenterRoute.name: (routeData) {
      final args = routeData.argsAs<HelpCenterRouteArgs>(
          orElse: () => const HelpCenterRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i32.HelpCenter(key: args.key));
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i33.HelpDetail(key: args.key, idx: args.idx));
    },
    MyselfRoute.name: (routeData) {
      final args = routeData.argsAs<MyselfRouteArgs>(
          orElse: () => const MyselfRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i34.Myself(key: args.key));
    },
    WalletPageRoute.name: (routeData) {
      final args = routeData.argsAs<WalletPageRouteArgs>(
          orElse: () => const WalletPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i35.WalletPage(key: args.key, params: args.params));
    },
    SignUpPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SignUpPageRouteArgs>(
          orElse: () =>
              SignUpPageRouteArgs(accountInfo: queryParams.get('accountInfo')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i36.SignUpPage(args.accountInfo,
              key: args.key, params: args.params));
    },
    GuideOnePageRoute.name: (routeData) {
      final args = routeData.argsAs<GuideOnePageRouteArgs>(
          orElse: () => const GuideOnePageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i37.GuideOnePage(key: args.key, params: args.params));
    },
    GuideTwoPageRoute.name: (routeData) {
      final args = routeData.argsAs<GuideTwoPageRouteArgs>(
          orElse: () => const GuideTwoPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i38.GuideTwoPage(key: args.key, params: args.params));
    },
    SteamInfoPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SteamInfoPageRouteArgs>(
          orElse: () => SteamInfoPageRouteArgs(
              accountInfo: queryParams.get('accountInfo')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i39.SteamInfoPage(args.accountInfo,
              key: args.key, params: args.params));
    },
    LevelDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<LevelDetailsRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i40.LevelDetails(
              key: args.key,
              marketHashName: args.marketHashName,
              itemId: args.itemId));
    },
    SecondaryDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<SecondaryDetailsRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i41.SecondaryDetails(key: args.key, goodsId: args.goodsId));
    },
    OrderbyRoute.name: (routeData) {
      final args = routeData.argsAs<OrderbyRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i42.Orderby(key: args.key, itemId: args.itemId));
    },
    WalletChargeLogPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i43.WalletChargeLogPage());
    },
    WalletFlowLogPageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i44.WalletFlowLogPage());
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i45.CollectionPage(
              key: args.key, collectionType: args.collectionType));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i46.MessagesPage(key: args.key, messageType: args.messageType));
    },
    BuyPayPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyPayPageRouteArgs>(
          orElse: () => const BuyPayPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i47.BuyPayPage(key: args.key, params: args.params));
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i48.BuyLogPage(
              key: args.key,
              orderStatus: args.orderStatus,
              params: args.params));
    },
    SellsPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellsPageRouteArgs>(
          orElse: () => const SellsPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i49.SellsPage(key: args.key, params: args.params));
    },
    SellSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellSendingPageRouteArgs>(
          orElse: () => const SellSendingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i50.SellSendingPage(key: args.key, params: args.params));
    },
    SellingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingPageRouteArgs>(
          orElse: () => const SellingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i51.SellingPage(key: args.key, params: args.params));
    },
    SellLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellLogPageRouteArgs>(
          orElse: () => const SellLogPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i52.SellLogPage(key: args.key, params: args.params));
    },
    SaleRecordRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i53.SaleRecord());
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>(
          orElse: () => const WantTabsPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i54.WantTabsPage(key: args.key, defaultTab: args.defaultTab));
    },
    WantRecvPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantRecvPageRouteArgs>(
          orElse: () => const WantRecvPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i55.WantRecvPage(key: args.key, params: args.params));
    },
    WantingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantingPageRouteArgs>(
          orElse: () => const WantingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i56.WantingPage(key: args.key, params: args.params));
    },
    WantDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WantDetailRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i57.WantDetail(key: args.key, item: args.item));
    },
    WantLaunchPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLaunchPageRouteArgs>(
          orElse: () => const WantLaunchPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i58.WantLaunchPage(key: args.key, params: args.params));
    },
    WantLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLogPageRouteArgs>(
          orElse: () => const WantLogPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i59.WantLogPage(key: args.key, params: args.params));
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>(
          orElse: () => const IdentificationPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i60.IdentificationPage(key: args.key, params: args.params));
    },
    SteamSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamSettingPageRouteArgs>(
          orElse: () => const SteamSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i61.SteamSettingPage(key: args.key, params: args.params));
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i62.TradeURLPage(args.url, key: args.key, params: args.params));
    },
    ApiKeyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () =>
              ApiKeyPageRouteArgs(apiKey: queryParams.optString('api_key')));
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child:
              _i63.ApiKeyPage(args.apiKey, key: args.key, params: args.params));
    },
    StoreSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<StoreSettingPageRouteArgs>(
          orElse: () => const StoreSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i64.StoreSettingPage(key: args.key, params: args.params));
    },
    MsgSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<MsgSettingPageRouteArgs>(
          orElse: () => const MsgSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i65.MsgSettingPage(key: args.key, params: args.params));
    },
    SafePageRoute.name: (routeData) {
      final args = routeData.argsAs<SafePageRouteArgs>(
          orElse: () => const SafePageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: _i66.SafePage(key: args.key));
    },
    WechatPageRoute.name: (routeData) {
      final args = routeData.argsAs<WechatPageRouteArgs>(
          orElse: () => const WechatPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i67.WechatPage(key: args.key, params: args.params));
    },
    SellerPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellerPageRouteArgs>(
          orElse: () => const SellerPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i68.SellerPage(key: args.key, params: args.params));
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i69.VerifyCodePage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              onResult: args.onResult));
    },
    WaitForSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WaitForSendingPageRouteArgs>(
          orElse: () => const WaitForSendingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i70.WaitForSendingPage(
              key: args.key, enableNavigationBar: args.enableNavigationBar));
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i71.PasswordSettingPage(
              key: args.key,
              phoneNumber: args.phoneNumber,
              loginToken: args.loginToken));
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i74.MaterialPageX<String>(
          routeData: routeData,
          child: _i72.SearchIndexPage(
              key: args.key, getKeyWorkResult: args.getKeyWorkResult));
    },
    ChangeNickNamePageRoute.name: (routeData) {
      return _i74.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i73.ChangeNickNamePage());
    }
  };

  @override
  List<_i74.RouteConfig> get routes => [
        _i74.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i74.RouteConfig(TypeDetailPageRoute.name, path: '/typeDetailPage'),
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
        _i74.RouteConfig(StocksManagerPageRoute.name,
            path: 'stocks/manager', guards: [authGuard]),
        _i74.RouteConfig(ModifyPricePageRoute.name,
            path: 'stocks/steam/sell/modify', guards: [authGuard]),
        _i74.RouteConfig(ShopSettingPageRoute.name, path: 'shop/setting'),
        _i74.RouteConfig(OrderDetailPageRoute.name, path: 'orders/:id'),
        _i74.RouteConfig(OrdersWantReceivingPageRoute.name,
            path: 'orders/want/receive'),
        _i74.RouteConfig(SystemSettingPageRoute.name,
            path: '/my/settings', guards: [authGuard]),
        _i74.RouteConfig(AccountSettingPageRoute.name,
            path: '/accountSettings'),
        _i74.RouteConfig(SettingPushPageRoute.name,
            path: '/settings/SettingPushPage', guards: [authGuard]),
        _i74.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i74.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i74.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i74.RouteConfig(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView'),
        _i74.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i74.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i74.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i74.RouteConfig(MyselfRoute.name,
            path: '/myself', guards: [authGuard]),
        _i74.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i74.RouteConfig(SignUpPageRoute.name, path: '/signup'),
        _i74.RouteConfig(GuideOnePageRoute.name, path: '/guideOne'),
        _i74.RouteConfig(GuideTwoPageRoute.name, path: '/guideTwo'),
        _i74.RouteConfig(SteamInfoPageRoute.name,
            path: '/steamInfo', guards: [authGuard]),
        _i74.RouteConfig(LevelDetailsRoute.name,
            path: '/levelDetails/levelDetails', guards: [authGuard]),
        _i74.RouteConfig(SecondaryDetailsRoute.name,
            path: '/levelDetails/secondaryDetails', guards: [authGuard]),
        _i74.RouteConfig(OrderbyRoute.name,
            path: '/orderby/index', guards: [authGuard]),
        _i74.RouteConfig(WalletChargeLogPageRoute.name,
            path: '/my/wallet/charge', guards: [authGuard]),
        _i74.RouteConfig(WalletFlowLogPageRoute.name,
            path: '/my/wallet/flow', guards: [authGuard]),
        _i74.RouteConfig(CollectionPageRoute.name,
            path: '/my/follow', guards: [authGuard]),
        _i74.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i74.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i74.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i74.RouteConfig(SellsPageRoute.name,
            path: '/my/sells', guards: [authGuard]),
        _i74.RouteConfig(SellSendingPageRoute.name,
            path: '/my/sell/sending', guards: [authGuard]),
        _i74.RouteConfig(SellingPageRoute.name,
            path: '/my/sell/ing', guards: [authGuard]),
        _i74.RouteConfig(SellLogPageRoute.name,
            path: '/my/sell/log', guards: [authGuard]),
        _i74.RouteConfig(SaleRecordRoute.name,
            path: '/my/sale/record', guards: [authGuard]),
        _i74.RouteConfig(WantTabsPageRoute.name,
            path: '/my/want/tabs', guards: [authGuard]),
        _i74.RouteConfig(WantRecvPageRoute.name,
            path: '/my/want/recv', guards: [authGuard]),
        _i74.RouteConfig(WantingPageRoute.name,
            path: '/my/want/ing', guards: [authGuard]),
        _i74.RouteConfig(WantDetailRoute.name,
            path: '/my/want/detail', guards: [authGuard]),
        _i74.RouteConfig(WantLaunchPageRoute.name,
            path: '/my/want/launch', guards: [authGuard]),
        _i74.RouteConfig(WantLogPageRoute.name,
            path: '/my/want/log', guards: [authGuard]),
        _i74.RouteConfig(IdentificationPageRoute.name,
            path: '/settings/identification'),
        _i74.RouteConfig(SteamSettingPageRoute.name,
            path: '/settings/steam', guards: [authGuard]),
        _i74.RouteConfig(TradeURLPageRoute.name,
            path: '/settings/steam/url', guards: [authGuard]),
        _i74.RouteConfig(ApiKeyPageRoute.name,
            path: '/settings/steam/api', guards: [authGuard]),
        _i74.RouteConfig(StoreSettingPageRoute.name,
            path: '/settings/store', guards: [authGuard]),
        _i74.RouteConfig(MsgSettingPageRoute.name,
            path: '/settings/msg', guards: [authGuard]),
        _i74.RouteConfig(SafePageRoute.name,
            path: '/settings/safe', guards: [authGuard]),
        _i74.RouteConfig(WechatPageRoute.name,
            path: '/settings/wechat', guards: [authGuard]),
        _i74.RouteConfig(SellerPageRoute.name,
            path: '/settings/seller', guards: [authGuard]),
        _i74.RouteConfig(VerifyCodePageRoute.name, path: '/verifycode'),
        _i74.RouteConfig(WaitForSendingPageRoute.name, path: 'stocks/waiting'),
        _i74.RouteConfig(PasswordSettingPageRoute.name,
            path: '/passwordSetting'),
        _i74.RouteConfig(SearchIndexPageRoute.name, path: '/searchIndexPage'),
        _i74.RouteConfig(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage')
      ];
}

/// generated route for
/// [_i1.TypeDetailPage]
class TypeDetailPageRoute extends _i74.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({_i75.Key? key, required String shortcutsValue})
      : super(TypeDetailPageRoute.name,
            path: '/typeDetailPage',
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
/// [_i2.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(DemoSearchEnterPageRoute.name, path: '/demo/demoSearchEnter');

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i3.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(DemoSearchKeyWordPageRoute.name, path: '/demo/demoSearchKeyword');

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i4.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(DemoCustomTabBarPageRoute.name, path: '/demo/demoCustomTabBar');

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i5.AppDialogDemoPage]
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
/// [_i6.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(DemoTabAppBarPageRoute.name, path: '/demo/demoTabAppBarPage');

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i7.DemoNetImagePage]
class DemoNetImagePageRoute extends _i74.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(DemoNetImagePageRoute.name, path: '/demo/demoNetImagePage');

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i8.DemoScreenRotate]
class DemoScreenRotateRoute extends _i74.PageRouteInfo<void> {
  const DemoScreenRotateRoute()
      : super(DemoScreenRotateRoute.name, path: '/demo/demoScreenRotate');

  static const String name = 'DemoScreenRotateRoute';
}

/// generated route for
/// [_i9.DemoShowGifPage]
class DemoShowGifPageRoute extends _i74.PageRouteInfo<void> {
  const DemoShowGifPageRoute()
      : super(DemoShowGifPageRoute.name, path: '/demo/demoShowGifPage');

  static const String name = 'DemoShowGifPageRoute';
}

/// generated route for
/// [_i10.DemoSliverAppBarPage]
class DemoSliverAppBarPageRoute extends _i74.PageRouteInfo<void> {
  const DemoSliverAppBarPageRoute()
      : super(DemoSliverAppBarPageRoute.name,
            path: '/demo/demoSliverAppBarPage');

  static const String name = 'DemoSliverAppBarPageRoute';
}

/// generated route for
/// [_i11.DemoIntlPage]
class DemoIntlPageRoute extends _i74.PageRouteInfo<void> {
  const DemoIntlPageRoute()
      : super(DemoIntlPageRoute.name, path: '/demo/demoIntlPage');

  static const String name = 'DemoIntlPageRoute';
}

/// generated route for
/// [_i12.DemoPlaceholderPage]
class DemoPlaceholderPageRoute extends _i74.PageRouteInfo<void> {
  const DemoPlaceholderPageRoute()
      : super(DemoPlaceholderPageRoute.name, path: '/demo/demoPlaceholderPage');

  static const String name = 'DemoPlaceholderPageRoute';
}

/// generated route for
/// [_i13.Login]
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
/// [_i14.LoginByPasswordPage]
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
/// [_i15.TransactionQuotationAssistantPage]
class TransactionQuotationAssistantPageRoute
    extends _i74.PageRouteInfo<TransactionQuotationAssistantPageRouteArgs> {
  TransactionQuotationAssistantPageRoute({_i75.Key? key, dynamic params})
      : super(TransactionQuotationAssistantPageRoute.name,
            path: '/tool/transactionQuotationAssistant',
            args: TransactionQuotationAssistantPageRouteArgs(
                key: key, params: params));

  static const String name = 'TransactionQuotationAssistantPageRoute';
}

class TransactionQuotationAssistantPageRouteArgs {
  const TransactionQuotationAssistantPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TransactionQuotationAssistantPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i16.SteamToSellPage]
class SteamToSellPageRoute
    extends _i74.PageRouteInfo<SteamToSellPageRouteArgs> {
  SteamToSellPageRoute({_i75.Key? key})
      : super(SteamToSellPageRoute.name,
            path: 'stocks/steam', args: SteamToSellPageRouteArgs(key: key));

  static const String name = 'SteamToSellPageRoute';
}

class SteamToSellPageRouteArgs {
  const SteamToSellPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'SteamToSellPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i17.ConfirmPricePage]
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
/// [_i18.SellingStockPage]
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
/// [_i19.StocksManagerPage]
class StocksManagerPageRoute
    extends _i74.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute(
      {_i75.Key? key,
      _i19.StocksManagerPageTab defaultTab = _i19.StocksManagerPageTab.selling})
      : super(StocksManagerPageRoute.name,
            path: 'stocks/manager',
            args: StocksManagerPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs(
      {this.key, this.defaultTab = _i19.StocksManagerPageTab.selling});

  final _i75.Key? key;

  final _i19.StocksManagerPageTab defaultTab;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i20.ModifyPricePage]
class ModifyPricePageRoute
    extends _i74.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute(
      {_i75.Key? key,
      required List<_i78.ModifyPriceStockDate> items,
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

  final _i75.Key? key;

  final List<_i78.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i21.ShopSettingPage]
class ShopSettingPageRoute extends _i74.PageRouteInfo<void> {
  const ShopSettingPageRoute()
      : super(ShopSettingPageRoute.name, path: 'shop/setting');

  static const String name = 'ShopSettingPageRoute';
}

/// generated route for
/// [_i22.OrderDetailPage]
class OrderDetailPageRoute
    extends _i74.PageRouteInfo<OrderDetailPageRouteArgs> {
  OrderDetailPageRoute({_i75.Key? key, required String orderId})
      : super(OrderDetailPageRoute.name,
            path: 'orders/:id',
            args: OrderDetailPageRouteArgs(key: key, orderId: orderId),
            rawPathParams: {'id': orderId});

  static const String name = 'OrderDetailPageRoute';
}

class OrderDetailPageRouteArgs {
  const OrderDetailPageRouteArgs({this.key, required this.orderId});

  final _i75.Key? key;

  final String orderId;

  @override
  String toString() {
    return 'OrderDetailPageRouteArgs{key: $key, orderId: $orderId}';
  }
}

/// generated route for
/// [_i23.OrdersWantReceivingPage]
class OrdersWantReceivingPageRoute extends _i74.PageRouteInfo<void> {
  const OrdersWantReceivingPageRoute()
      : super(OrdersWantReceivingPageRoute.name, path: 'orders/want/receive');

  static const String name = 'OrdersWantReceivingPageRoute';
}

/// generated route for
/// [_i24.SystemSettingPage]
class SystemSettingPageRoute
    extends _i74.PageRouteInfo<SystemSettingPageRouteArgs> {
  SystemSettingPageRoute({_i75.Key? key})
      : super(SystemSettingPageRoute.name,
            path: '/my/settings', args: SystemSettingPageRouteArgs(key: key));

  static const String name = 'SystemSettingPageRoute';
}

class SystemSettingPageRouteArgs {
  const SystemSettingPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'SystemSettingPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i25.AccountSettingPage]
class AccountSettingPageRoute
    extends _i74.PageRouteInfo<AccountSettingPageRouteArgs> {
  AccountSettingPageRoute({_i75.Key? key})
      : super(AccountSettingPageRoute.name,
            path: '/accountSettings',
            args: AccountSettingPageRouteArgs(key: key));

  static const String name = 'AccountSettingPageRoute';
}

class AccountSettingPageRouteArgs {
  const AccountSettingPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'AccountSettingPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i26.SettingPushPage]
class SettingPushPageRoute extends _i74.PageRouteInfo<void> {
  const SettingPushPageRoute()
      : super(SettingPushPageRoute.name, path: '/settings/SettingPushPage');

  static const String name = 'SettingPushPageRoute';
}

/// generated route for
/// [_i27.AboutPage]
class AboutPageRoute extends _i74.PageRouteInfo<AboutPageRouteArgs> {
  AboutPageRoute({_i75.Key? key})
      : super(AboutPageRoute.name,
            path: '/myself/settings/about', args: AboutPageRouteArgs(key: key));

  static const String name = 'AboutPageRoute';
}

class AboutPageRouteArgs {
  const AboutPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'AboutPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i28.AppMain]
class AppMainRoute extends _i74.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i75.Key? key, dynamic params})
      : super(AppMainRoute.name,
            path: '/appMain', args: AppMainRouteArgs(key: key, params: params));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'AppMainRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i29.WebViewPage]
class WebViewPageRoute extends _i74.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      _i75.Key? key})
      : super(WebViewPageRoute.name,
            path: '/webView',
            args: WebViewPageRouteArgs(
                token: token, title: title, url: url, key: key),
            rawQueryParams: {'token': token, 'title': title, 'url': url});

  static const String name = 'WebViewPageRoute';
}

class WebViewPageRouteArgs {
  const WebViewPageRouteArgs(
      {required this.token, required this.title, required this.url, this.key});

  final String? token;

  final String? title;

  final String? url;

  final _i75.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{token: $token, title: $title, url: $url, key: $key}';
  }
}

/// generated route for
/// [_i30.InvisibleWebViewPage]
class InvisibleWebViewPageRoute
    extends _i74.PageRouteInfo<InvisibleWebViewPageRouteArgs> {
  InvisibleWebViewPageRoute(
      {required String? token,
      required String? title,
      required String? url,
      _i75.Key? key})
      : super(InvisibleWebViewPageRoute.name,
            path: '/invisibleWebView',
            args: InvisibleWebViewPageRouteArgs(
                token: token, title: title, url: url, key: key),
            rawQueryParams: {'token': token, 'title': title, 'url': url});

  static const String name = 'InvisibleWebViewPageRoute';
}

class InvisibleWebViewPageRouteArgs {
  const InvisibleWebViewPageRouteArgs(
      {required this.token, required this.title, required this.url, this.key});

  final String? token;

  final String? title;

  final String? url;

  final _i75.Key? key;

  @override
  String toString() {
    return 'InvisibleWebViewPageRouteArgs{token: $token, title: $title, url: $url, key: $key}';
  }
}

/// generated route for
/// [_i31.SplashPage]
class SplashPageRoute extends _i74.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({_i75.Key? key})
      : super(SplashPageRoute.name,
            path: '/splashPage', args: SplashPageRouteArgs(key: key));

  static const String name = 'SplashPageRoute';
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'SplashPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i32.HelpCenter]
class HelpCenterRoute extends _i74.PageRouteInfo<HelpCenterRouteArgs> {
  HelpCenterRoute({_i75.Key? key})
      : super(HelpCenterRoute.name,
            path: '/help', args: HelpCenterRouteArgs(key: key));

  static const String name = 'HelpCenterRoute';
}

class HelpCenterRouteArgs {
  const HelpCenterRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'HelpCenterRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i33.HelpDetail]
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
/// [_i34.Myself]
class MyselfRoute extends _i74.PageRouteInfo<MyselfRouteArgs> {
  MyselfRoute({_i75.Key? key})
      : super(MyselfRoute.name,
            path: '/myself', args: MyselfRouteArgs(key: key));

  static const String name = 'MyselfRoute';
}

class MyselfRouteArgs {
  const MyselfRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'MyselfRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i35.WalletPage]
class WalletPageRoute extends _i74.PageRouteInfo<WalletPageRouteArgs> {
  WalletPageRoute({_i75.Key? key, dynamic params})
      : super(WalletPageRoute.name,
            path: '/my/wallet',
            args: WalletPageRouteArgs(key: key, params: params));

  static const String name = 'WalletPageRoute';
}

class WalletPageRouteArgs {
  const WalletPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WalletPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i36.SignUpPage]
class SignUpPageRoute extends _i74.PageRouteInfo<SignUpPageRouteArgs> {
  SignUpPageRoute(
      {required _i77.PackAccountRegedit? accountInfo,
      _i75.Key? key,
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

  final _i77.PackAccountRegedit? accountInfo;

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SignUpPageRouteArgs{accountInfo: $accountInfo, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i37.GuideOnePage]
class GuideOnePageRoute extends _i74.PageRouteInfo<GuideOnePageRouteArgs> {
  GuideOnePageRoute({_i75.Key? key, dynamic params})
      : super(GuideOnePageRoute.name,
            path: '/guideOne',
            args: GuideOnePageRouteArgs(key: key, params: params));

  static const String name = 'GuideOnePageRoute';
}

class GuideOnePageRouteArgs {
  const GuideOnePageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'GuideOnePageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i38.GuideTwoPage]
class GuideTwoPageRoute extends _i74.PageRouteInfo<GuideTwoPageRouteArgs> {
  GuideTwoPageRoute({_i75.Key? key, dynamic params})
      : super(GuideTwoPageRoute.name,
            path: '/guideTwo',
            args: GuideTwoPageRouteArgs(key: key, params: params));

  static const String name = 'GuideTwoPageRoute';
}

class GuideTwoPageRouteArgs {
  const GuideTwoPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'GuideTwoPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i39.SteamInfoPage]
class SteamInfoPageRoute extends _i74.PageRouteInfo<SteamInfoPageRouteArgs> {
  SteamInfoPageRoute(
      {required _i77.Account? accountInfo, _i75.Key? key, dynamic params})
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

  final _i77.Account? accountInfo;

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamInfoPageRouteArgs{accountInfo: $accountInfo, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i40.LevelDetails]
class LevelDetailsRoute extends _i74.PageRouteInfo<LevelDetailsRouteArgs> {
  LevelDetailsRoute(
      {_i75.Key? key, required String marketHashName, required int itemId})
      : super(LevelDetailsRoute.name,
            path: '/levelDetails/levelDetails',
            args: LevelDetailsRouteArgs(
                key: key, marketHashName: marketHashName, itemId: itemId));

  static const String name = 'LevelDetailsRoute';
}

class LevelDetailsRouteArgs {
  const LevelDetailsRouteArgs(
      {this.key, required this.marketHashName, required this.itemId});

  final _i75.Key? key;

  final String marketHashName;

  final int itemId;

  @override
  String toString() {
    return 'LevelDetailsRouteArgs{key: $key, marketHashName: $marketHashName, itemId: $itemId}';
  }
}

/// generated route for
/// [_i41.SecondaryDetails]
class SecondaryDetailsRoute
    extends _i74.PageRouteInfo<SecondaryDetailsRouteArgs> {
  SecondaryDetailsRoute({_i75.Key? key, required int goodsId})
      : super(SecondaryDetailsRoute.name,
            path: '/levelDetails/secondaryDetails',
            args: SecondaryDetailsRouteArgs(key: key, goodsId: goodsId));

  static const String name = 'SecondaryDetailsRoute';
}

class SecondaryDetailsRouteArgs {
  const SecondaryDetailsRouteArgs({this.key, required this.goodsId});

  final _i75.Key? key;

  final int goodsId;

  @override
  String toString() {
    return 'SecondaryDetailsRouteArgs{key: $key, goodsId: $goodsId}';
  }
}

/// generated route for
/// [_i42.Orderby]
class OrderbyRoute extends _i74.PageRouteInfo<OrderbyRouteArgs> {
  OrderbyRoute({_i75.Key? key, required int? itemId})
      : super(OrderbyRoute.name,
            path: '/orderby/index',
            args: OrderbyRouteArgs(key: key, itemId: itemId));

  static const String name = 'OrderbyRoute';
}

class OrderbyRouteArgs {
  const OrderbyRouteArgs({this.key, required this.itemId});

  final _i75.Key? key;

  final int? itemId;

  @override
  String toString() {
    return 'OrderbyRouteArgs{key: $key, itemId: $itemId}';
  }
}

/// generated route for
/// [_i43.WalletChargeLogPage]
class WalletChargeLogPageRoute extends _i74.PageRouteInfo<void> {
  const WalletChargeLogPageRoute()
      : super(WalletChargeLogPageRoute.name, path: '/my/wallet/charge');

  static const String name = 'WalletChargeLogPageRoute';
}

/// generated route for
/// [_i44.WalletFlowLogPage]
class WalletFlowLogPageRoute extends _i74.PageRouteInfo<void> {
  const WalletFlowLogPageRoute()
      : super(WalletFlowLogPageRoute.name, path: '/my/wallet/flow');

  static const String name = 'WalletFlowLogPageRoute';
}

/// generated route for
/// [_i45.CollectionPage]
class CollectionPageRoute extends _i74.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute(
      {_i75.Key? key, required _i45.CollectionType collectionType})
      : super(CollectionPageRoute.name,
            path: '/my/follow',
            args: CollectionPageRouteArgs(
                key: key, collectionType: collectionType));

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({this.key, required this.collectionType});

  final _i75.Key? key;

  final _i45.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i46.MessagesPage]
class MessagesPageRoute extends _i74.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i75.Key? key, _i46.MessageType? messageType})
      : super(MessagesPageRoute.name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, messageType: messageType));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.messageType});

  final _i75.Key? key;

  final _i46.MessageType? messageType;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, messageType: $messageType}';
  }
}

/// generated route for
/// [_i47.BuyPayPage]
class BuyPayPageRoute extends _i74.PageRouteInfo<BuyPayPageRouteArgs> {
  BuyPayPageRoute({_i75.Key? key, dynamic params})
      : super(BuyPayPageRoute.name,
            path: '/my/buy/pay',
            args: BuyPayPageRouteArgs(key: key, params: params));

  static const String name = 'BuyPayPageRoute';
}

class BuyPayPageRouteArgs {
  const BuyPayPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyPayPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i48.BuyLogPage]
class BuyLogPageRoute extends _i74.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute({_i75.Key? key, required int orderStatus, dynamic params})
      : super(BuyLogPageRoute.name,
            path: '/my/buy/log',
            args: BuyLogPageRouteArgs(
                key: key, orderStatus: orderStatus, params: params));

  static const String name = 'BuyLogPageRoute';
}

class BuyLogPageRouteArgs {
  const BuyLogPageRouteArgs({this.key, required this.orderStatus, this.params});

  final _i75.Key? key;

  final int orderStatus;

  final dynamic params;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, orderStatus: $orderStatus, params: $params}';
  }
}

/// generated route for
/// [_i49.SellsPage]
class SellsPageRoute extends _i74.PageRouteInfo<SellsPageRouteArgs> {
  SellsPageRoute({_i75.Key? key, dynamic params})
      : super(SellsPageRoute.name,
            path: '/my/sells',
            args: SellsPageRouteArgs(key: key, params: params));

  static const String name = 'SellsPageRoute';
}

class SellsPageRouteArgs {
  const SellsPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellsPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i50.SellSendingPage]
class SellSendingPageRoute
    extends _i74.PageRouteInfo<SellSendingPageRouteArgs> {
  SellSendingPageRoute({_i75.Key? key, dynamic params})
      : super(SellSendingPageRoute.name,
            path: '/my/sell/sending',
            args: SellSendingPageRouteArgs(key: key, params: params));

  static const String name = 'SellSendingPageRoute';
}

class SellSendingPageRouteArgs {
  const SellSendingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellSendingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i51.SellingPage]
class SellingPageRoute extends _i74.PageRouteInfo<SellingPageRouteArgs> {
  SellingPageRoute({_i75.Key? key, dynamic params})
      : super(SellingPageRoute.name,
            path: '/my/sell/ing',
            args: SellingPageRouteArgs(key: key, params: params));

  static const String name = 'SellingPageRoute';
}

class SellingPageRouteArgs {
  const SellingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i52.SellLogPage]
class SellLogPageRoute extends _i74.PageRouteInfo<SellLogPageRouteArgs> {
  SellLogPageRoute({_i75.Key? key, dynamic params})
      : super(SellLogPageRoute.name,
            path: '/my/sell/log',
            args: SellLogPageRouteArgs(key: key, params: params));

  static const String name = 'SellLogPageRoute';
}

class SellLogPageRouteArgs {
  const SellLogPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i53.SaleRecord]
class SaleRecordRoute extends _i74.PageRouteInfo<void> {
  const SaleRecordRoute()
      : super(SaleRecordRoute.name, path: '/my/sale/record');

  static const String name = 'SaleRecordRoute';
}

/// generated route for
/// [_i54.WantTabsPage]
class WantTabsPageRoute extends _i74.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute(
      {_i75.Key? key,
      _i54.WantTabsPageTab defaultTab = _i54.WantTabsPageTab.launch})
      : super(WantTabsPageRoute.name,
            path: '/my/want/tabs',
            args: WantTabsPageRouteArgs(key: key, defaultTab: defaultTab));

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs(
      {this.key, this.defaultTab = _i54.WantTabsPageTab.launch});

  final _i75.Key? key;

  final _i54.WantTabsPageTab defaultTab;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i55.WantRecvPage]
class WantRecvPageRoute extends _i74.PageRouteInfo<WantRecvPageRouteArgs> {
  WantRecvPageRoute({_i75.Key? key, dynamic params})
      : super(WantRecvPageRoute.name,
            path: '/my/want/recv',
            args: WantRecvPageRouteArgs(key: key, params: params));

  static const String name = 'WantRecvPageRoute';
}

class WantRecvPageRouteArgs {
  const WantRecvPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantRecvPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i56.WantingPage]
class WantingPageRoute extends _i74.PageRouteInfo<WantingPageRouteArgs> {
  WantingPageRoute({_i75.Key? key, dynamic params})
      : super(WantingPageRoute.name,
            path: '/my/want/ing',
            args: WantingPageRouteArgs(key: key, params: params));

  static const String name = 'WantingPageRoute';
}

class WantingPageRouteArgs {
  const WantingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i57.WantDetail]
class WantDetailRoute extends _i74.PageRouteInfo<WantDetailRouteArgs> {
  WantDetailRoute({_i75.Key? key, required _i77.Wanted item})
      : super(WantDetailRoute.name,
            path: '/my/want/detail',
            args: WantDetailRouteArgs(key: key, item: item));

  static const String name = 'WantDetailRoute';
}

class WantDetailRouteArgs {
  const WantDetailRouteArgs({this.key, required this.item});

  final _i75.Key? key;

  final _i77.Wanted item;

  @override
  String toString() {
    return 'WantDetailRouteArgs{key: $key, item: $item}';
  }
}

/// generated route for
/// [_i58.WantLaunchPage]
class WantLaunchPageRoute extends _i74.PageRouteInfo<WantLaunchPageRouteArgs> {
  WantLaunchPageRoute({_i75.Key? key, dynamic params})
      : super(WantLaunchPageRoute.name,
            path: '/my/want/launch',
            args: WantLaunchPageRouteArgs(key: key, params: params));

  static const String name = 'WantLaunchPageRoute';
}

class WantLaunchPageRouteArgs {
  const WantLaunchPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLaunchPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i59.WantLogPage]
class WantLogPageRoute extends _i74.PageRouteInfo<WantLogPageRouteArgs> {
  WantLogPageRoute({_i75.Key? key, dynamic params})
      : super(WantLogPageRoute.name,
            path: '/my/want/log',
            args: WantLogPageRouteArgs(key: key, params: params));

  static const String name = 'WantLogPageRoute';
}

class WantLogPageRouteArgs {
  const WantLogPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i60.IdentificationPage]
class IdentificationPageRoute
    extends _i74.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i75.Key? key, dynamic params})
      : super(IdentificationPageRoute.name,
            path: '/settings/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i61.SteamSettingPage]
class SteamSettingPageRoute
    extends _i74.PageRouteInfo<SteamSettingPageRouteArgs> {
  SteamSettingPageRoute({_i75.Key? key, dynamic params})
      : super(SteamSettingPageRoute.name,
            path: '/settings/steam',
            args: SteamSettingPageRouteArgs(key: key, params: params));

  static const String name = 'SteamSettingPageRoute';
}

class SteamSettingPageRouteArgs {
  const SteamSettingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i62.TradeURLPage]
class TradeURLPageRoute extends _i74.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({required String? url, _i75.Key? key, dynamic params})
      : super(TradeURLPageRoute.name,
            path: '/settings/steam/url',
            args: TradeURLPageRouteArgs(url: url, key: key, params: params),
            rawQueryParams: {'url': url});

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({required this.url, this.key, this.params});

  final String? url;

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i63.ApiKeyPage]
class ApiKeyPageRoute extends _i74.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({required String? apiKey, _i75.Key? key, dynamic params})
      : super(ApiKeyPageRoute.name,
            path: '/settings/steam/api',
            args: ApiKeyPageRouteArgs(apiKey: apiKey, key: key, params: params),
            rawQueryParams: {'api_key': apiKey});

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({required this.apiKey, this.key, this.params});

  final String? apiKey;

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{apiKey: $apiKey, key: $key, params: $params}';
  }
}

/// generated route for
/// [_i64.StoreSettingPage]
class StoreSettingPageRoute
    extends _i74.PageRouteInfo<StoreSettingPageRouteArgs> {
  StoreSettingPageRoute({_i75.Key? key, dynamic params})
      : super(StoreSettingPageRoute.name,
            path: '/settings/store',
            args: StoreSettingPageRouteArgs(key: key, params: params));

  static const String name = 'StoreSettingPageRoute';
}

class StoreSettingPageRouteArgs {
  const StoreSettingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'StoreSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i65.MsgSettingPage]
class MsgSettingPageRoute extends _i74.PageRouteInfo<MsgSettingPageRouteArgs> {
  MsgSettingPageRoute({_i75.Key? key, dynamic params})
      : super(MsgSettingPageRoute.name,
            path: '/settings/msg',
            args: MsgSettingPageRouteArgs(key: key, params: params));

  static const String name = 'MsgSettingPageRoute';
}

class MsgSettingPageRouteArgs {
  const MsgSettingPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MsgSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i66.SafePage]
class SafePageRoute extends _i74.PageRouteInfo<SafePageRouteArgs> {
  SafePageRoute({_i75.Key? key})
      : super(SafePageRoute.name,
            path: '/settings/safe', args: SafePageRouteArgs(key: key));

  static const String name = 'SafePageRoute';
}

class SafePageRouteArgs {
  const SafePageRouteArgs({this.key});

  final _i75.Key? key;

  @override
  String toString() {
    return 'SafePageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i67.WechatPage]
class WechatPageRoute extends _i74.PageRouteInfo<WechatPageRouteArgs> {
  WechatPageRoute({_i75.Key? key, dynamic params})
      : super(WechatPageRoute.name,
            path: '/settings/wechat',
            args: WechatPageRouteArgs(key: key, params: params));

  static const String name = 'WechatPageRoute';
}

class WechatPageRouteArgs {
  const WechatPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WechatPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i68.SellerPage]
class SellerPageRoute extends _i74.PageRouteInfo<SellerPageRouteArgs> {
  SellerPageRoute({_i75.Key? key, dynamic params})
      : super(SellerPageRoute.name,
            path: '/settings/seller',
            args: SellerPageRouteArgs(key: key, params: params));

  static const String name = 'SellerPageRoute';
}

class SellerPageRouteArgs {
  const SellerPageRouteArgs({this.key, this.params});

  final _i75.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellerPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i69.VerifyCodePage]
class VerifyCodePageRoute extends _i74.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute(
      {_i75.Key? key,
      required String phoneNumber,
      void Function({_i77.Account? user})? onResult})
      : super(VerifyCodePageRoute.name,
            path: '/verifycode',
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
/// [_i70.WaitForSendingPage]
class WaitForSendingPageRoute
    extends _i74.PageRouteInfo<WaitForSendingPageRouteArgs> {
  WaitForSendingPageRoute({_i75.Key? key, bool enableNavigationBar = false})
      : super(WaitForSendingPageRoute.name,
            path: 'stocks/waiting',
            args: WaitForSendingPageRouteArgs(
                key: key, enableNavigationBar: enableNavigationBar));

  static const String name = 'WaitForSendingPageRoute';
}

class WaitForSendingPageRouteArgs {
  const WaitForSendingPageRouteArgs(
      {this.key, this.enableNavigationBar = false});

  final _i75.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'WaitForSendingPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i71.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i74.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute(
      {_i75.Key? key, dynamic phoneNumber, dynamic loginToken})
      : super(PasswordSettingPageRoute.name,
            path: '/passwordSetting',
            args: PasswordSettingPageRouteArgs(
                key: key, phoneNumber: phoneNumber, loginToken: loginToken));

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs(
      {this.key, this.phoneNumber, this.loginToken});

  final _i75.Key? key;

  final dynamic phoneNumber;

  final dynamic loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i72.SearchIndexPage]
class SearchIndexPageRoute
    extends _i74.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({_i75.Key? key, bool? getKeyWorkResult})
      : super(SearchIndexPageRoute.name,
            path: '/searchIndexPage',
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
/// [_i73.ChangeNickNamePage]
class ChangeNickNamePageRoute extends _i74.PageRouteInfo<void> {
  const ChangeNickNamePageRoute()
      : super(ChangeNickNamePageRoute.name,
            path: '/setting/changeNickNamePage');

  static const String name = 'ChangeNickNamePageRoute';
}
