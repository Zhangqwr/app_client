// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************
//
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i94;
import 'package:decimal/decimal.dart' as _i100;
import 'package:flutter/material.dart' as _i95;
import 'package:openapi/openapi.dart' as _i97;
import 'package:webview_flutter/webview_flutter.dart' as _i101;

import '../pages/app_main/root_tabs_page.dart' as _i1;
import '../pages/browser/browser_page.dart' as _i57;
import '../pages/browser/browser_test_page.dart' as _i58;
import '../pages/browser/invisible_paysolution_true_money_webview_page.dart'
    as _i62;
import '../pages/browser/invisible_paysolution_webview_page.dart' as _i61;
import '../pages/browser/invisible_steam_webview_page.dart' as _i60;
import '../pages/browser/reveal_steam_url_page.dart' as _i67;
import '../pages/browser/steam_apikey_update_page.dart' as _i64;
import '../pages/browser/steam_cookie_update_page.dart' as _i66;
import '../pages/browser/steam_inventory_update_page.dart' as _i65;
import '../pages/browser/steam_login_browser_page.dart' as _i56;
import '../pages/browser/steam_trade_offer_handler_page.dart' as _i68;
import '../pages/browser/steam_tradeoffer_update_page.dart' as _i63;
import '../pages/browser/steam_webview_page.dart' as _i59;
import '../pages/customer_service/customer_service_center.dart' as _i46;
import '../pages/demo/demo_custom_tab_bar.dart' as _i11;
import '../pages/demo/demo_intl_page.dart' as _i18;
import '../pages/demo/demo_netimage.dart' as _i14;
import '../pages/demo/demo_placeholder_page.dart' as _i19;
import '../pages/demo/demo_screen_rotate.dart' as _i15;
import '../pages/demo/demo_search_enter_page.dart' as _i9;
import '../pages/demo/demo_search_keyword_page.dart' as _i10;
import '../pages/demo/demo_show_gif_page.dart' as _i16;
import '../pages/demo/demo_sliver_appbar_page.dart' as _i17;
import '../pages/demo/demo_tab_app_bar_page.dart' as _i13;
import '../pages/home/home.dart' as _i90;
import '../pages/level_details/accessory_category_detail_page.dart' as _i4;
import '../pages/level_details/accessory_detail_page.dart' as _i5;
import '../pages/login/guide_one.dart' as _i75;
import '../pages/login/guide_two.dart' as _i76;
import '../pages/login/login.dart' as _i21;
import '../pages/login/login_by_password.dart' as _i22;
import '../pages/login/password_setting.dart' as _i88;
import '../pages/login/sign_up.dart' as _i74;
import '../pages/login/steam_info.dart' as _i77;
import '../pages/login/verify_code.dart' as _i87;
import '../pages/market/shopping_mall.dart' as _i91;
import '../pages/market/type_detail_page.dart' as _i3;
import '../pages/myself/buy_pay.dart' as _i82;
import '../pages/myself/collection_page.dart' as _i78;
import '../pages/myself/exchange_code.dart' as _i80;
import '../pages/myself/merchant_statistics.dart' as _i79;
import '../pages/myself/messages.dart' as _i81;
import '../pages/myself/myself.dart' as _i93;
import '../pages/myself/quotation_assistant/transaction_quotation_assistant.dart'
    as _i23;
import '../pages/myself/setting_push.dart' as _i38;
import '../pages/order/detail/order_detail_page.dart' as _i35;
import '../pages/order/list/buy_order_page.dart' as _i29;
import '../pages/order/list/buy_order_waiting_pay_page.dart' as _i30;
import '../pages/order/list/buy_order_waiting_receive_page.dart' as _i31;
import '../pages/order/list/buy_order_waiting_send_trade_page.dart' as _i32;
import '../pages/order/list/sell_order_page.dart' as _i33;
import '../pages/order/list/sell_order_waiting_deliver_page.dart' as _i34;
import '../pages/private/page_switcher_test.dart' as _i2;
import '../pages/search/search_index_page.dart' as _i89;
import '../pages/section/discount_rank.dart' as _i8;
import '../pages/section/suit.dart' as _i6;
import '../pages/section/trend_rank.dart' as _i7;
import '../pages/settings/about.dart' as _i39;
import '../pages/settings/account_setting.dart' as _i37;
import '../pages/settings/api_key.dart' as _i85;
import '../pages/settings/auto_receive_setting.dart' as _i47;
import '../pages/settings/bind_phone_input_code.dart' as _i41;
import '../pages/settings/bind_phone_input_number.dart' as _i40;
import '../pages/settings/change_nickname.dart' as _i44;
import '../pages/settings/identification.dart' as _i83;
import '../pages/settings/language_setting.dart' as _i42;
import '../pages/settings/msg_setting.dart' as _i45;
import '../pages/settings/safe_setting.dart' as _i86;
import '../pages/settings/steam_setting.dart' as _i43;
import '../pages/settings/system_setting.dart' as _i36;
import '../pages/settings/trade_url.dart' as _i84;
import '../pages/shop/shop_setting.dart' as _i28;
import '../pages/splash/splash_page.dart' as _i73;
import '../pages/stocks/confirm_price.dart' as _i25;
import '../pages/stocks/modify_price.dart' as _i27;
import '../pages/stocks/selling_stocks.dart' as _i26;
import '../pages/stocks/steam_to_sell.dart' as _i24;
import '../pages/stocks/stocks_manager.dart' as _i92;
import '../pages/stocks/widgets/modify_price_stock.dart' as _i98;
import '../pages/wallet/add_bank_card.dart' as _i55;
import '../pages/wallet/pay_result.dart' as _i54;
import '../pages/wallet/prompt_pay.dart' as _i52;
import '../pages/wallet/recharge_log_page.dart' as _i50;
import '../pages/wallet/true_money.dart' as _i53;
import '../pages/wallet/wallet.dart' as _i48;
import '../pages/wallet/wallet_flow_log.dart' as _i49;
import '../pages/wallet/withdraw_log_page.dart' as _i51;
import '../pages/want/want_accessory_picker_page.dart' as _i72;
import '../pages/want/want_creation_page.dart' as _i69;
import '../pages/want/want_detail.dart' as _i70;
import '../pages/want/want_tabs.dart' as _i71;
import '../utils/tool/event_tracker_page_name.dart' as _i99;
import '../widgets/async/demo.dart' as _i20;
import '../widgets/dialog/demo.dart' as _i12;
import 'auth_route_guard.dart' as _i96;

class AppRouter extends _i94.RootStackRouter {
  AppRouter({
    _i95.GlobalKey<_i95.NavigatorState>? navigatorKey,
    required this.authGuard,
  }) : super(navigatorKey);

  final _i96.AuthGuard authGuard;

  @override
  final Map<String, _i94.PageFactory> pagesMap = {
    RootTabsPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i1.RootTabsPage(),
      );
    },
    PageSwitcherTestRoute.name: (routeData) {
      final args = routeData.argsAs<PageSwitcherTestRouteArgs>(
          orElse: () => const PageSwitcherTestRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i2.PageSwitcherTest(key: args.key),
      );
    },
    TypeDetailPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TypeDetailPageRouteArgs>(
          orElse: () => TypeDetailPageRouteArgs(
              shortcutsValue: queryParams.optString('name')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i3.TypeDetailPage(
          key: args.key,
          shortcutsValue: args.shortcutsValue,
        ),
      );
    },
    AccessoryCategoryDetailPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<AccessoryCategoryDetailPageRouteArgs>(
          orElse: () => AccessoryCategoryDetailPageRouteArgs(
                marketHashName: queryParams.optString('name'),
                activityCode: queryParams.optString('activity_code'),
                defaultShowMenu: queryParams.optString('default_show_menu'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i4.AccessoryCategoryDetailPage(
          key: args.key,
          marketHashName: args.marketHashName,
          activityCode: args.activityCode,
          zeroBuyActivity: args.zeroBuyActivity,
          defaultShowMenu: args.defaultShowMenu,
        ),
      );
    },
    SecondaryDetailsRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SecondaryDetailsRouteArgs>(
          orElse: () => SecondaryDetailsRouteArgs(
                appAsset: queryParams.optString('appAsset'),
                hashName: queryParams.optString('hashName'),
                steamAppAsset: queryParams.optString('steamAppAsset'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i5.SecondaryDetails(
          key: args.key,
          appAsset: args.appAsset,
          hashName: args.hashName,
          steamAppAsset: args.steamAppAsset,
          fromMarket: args.fromMarket,
        ),
      );
    },
    SuitPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i6.SuitPage(),
      );
    },
    TrendRankRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i7.TrendRank(),
      );
    },
    DiscountRankRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i8.DiscountRank(),
      );
    },
    DemoSearchEnterPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i9.DemoSearchEnterPage(),
      );
    },
    DemoSearchKeyWordPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i10.DemoSearchKeyWordPage(),
      );
    },
    DemoCustomTabBarPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i11.DemoCustomTabBarPage(),
      );
    },
    AppDialogDemoPageRoute.name: (routeData) {
      final args = routeData.argsAs<AppDialogDemoPageRouteArgs>(
          orElse: () => const AppDialogDemoPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i12.AppDialogDemoPage(key: args.key),
      );
    },
    DemoTabAppBarPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i13.DemoTabAppBarPage(),
      );
    },
    DemoNetImagePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i14.DemoNetImagePage(),
      );
    },
    DemoScreenRotateRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i15.DemoScreenRotate(),
      );
    },
    DemoShowGifPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i16.DemoShowGifPage(),
      );
    },
    DemoSliverAppBarPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i17.DemoSliverAppBarPage(),
      );
    },
    DemoIntlPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i18.DemoIntlPage(),
      );
    },
    DemoPlaceholderPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i19.DemoPlaceholderPage(),
      );
    },
    AsyncWidgetDemoPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i20.AsyncWidgetDemoPage(),
      );
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i21.Login(
          key: args.key,
          onResult: args.onResult,
          autoPop: args.autoPop,
        ),
      );
    },
    LoginByPasswordPageRoute.name: (routeData) {
      final args = routeData.argsAs<LoginByPasswordPageRouteArgs>(
          orElse: () => const LoginByPasswordPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i22.LoginByPasswordPage(
          key: args.key,
          onResult: args.onResult,
        ),
      );
    },
    TransactionQuotationAssistantPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i23.TransactionQuotationAssistantPage(),
      );
    },
    SteamToSellPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i24.SteamToSellPage(),
      );
    },
    ConfirmPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ConfirmPricePageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i25.ConfirmPricePage(
          key: args.key,
          items: args.items,
          onSuccess: args.onSuccess,
        ),
      );
    },
    SellingStockPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingStockPageRouteArgs>(
          orElse: () => const SellingStockPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i26.SellingStockPage(
          key: args.key,
          enableNavigationBar: args.enableNavigationBar,
        ),
      );
    },
    ModifyPricePageRoute.name: (routeData) {
      final args = routeData.argsAs<ModifyPricePageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i27.ModifyPricePage(
          key: args.key,
          items: args.items,
        ),
      );
    },
    ShopSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<ShopSettingPageRouteArgs>(
          orElse: () => const ShopSettingPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i28.ShopSettingPage(
          key: args.key,
          fromPage: args.fromPage,
        ),
      );
    },
    BuyOrderPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<BuyOrderPageRouteArgs>(
          orElse: () => BuyOrderPageRouteArgs(
              sendAllTradeOffer: queryParams.optBool('send_all_trade_offer')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i29.BuyOrderPage(
          key: args.key,
          sendAllTradeOffer: args.sendAllTradeOffer,
        ),
      );
    },
    BuyOrderWaitingPayPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i30.BuyOrderWaitingPayPage(),
      );
    },
    BuyOrderWaitingReceivePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i31.BuyOrderWaitingReceivePage(),
      );
    },
    BuyOrderWaitingSendTradePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i32.BuyOrderWaitingSendTradePage(),
      );
    },
    SellOrderPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i33.SellOrderPage(),
      );
    },
    SellOrderWaitingDeliverPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i34.SellOrderWaitingDeliverPage(),
      );
    },
    OrderDetailPageRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<OrderDetailPageRouteArgs>(
          orElse: () =>
              OrderDetailPageRouteArgs(orderId: pathParams.getString('id')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i35.OrderDetailPage(
          key: args.key,
          orderId: args.orderId,
          pageFrom: args.pageFrom,
        ),
      );
    },
    SystemSettingPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i36.SystemSettingPage(),
      );
    },
    AccountSettingPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i37.AccountSettingPage(),
      );
    },
    SettingPushPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i38.SettingPushPage(),
      );
    },
    AboutPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i39.AboutPage(),
      );
    },
    BindPhoneInputNumberPageRoute.name: (routeData) {
      final args = routeData.argsAs<BindPhoneInputNumberPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i40.BindPhoneInputNumberPage(
          key: args.key,
          enableSkip: args.enableSkip,
        ),
      );
    },
    BindPhoneInputCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<BindPhoneInputCodePageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i41.BindPhoneInputCodePage(
          key: args.key,
          countryCode: args.countryCode,
          phoneNumber: args.phoneNumber,
        ),
      );
    },
    LanguageSettingRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i42.LanguageSetting(),
      );
    },
    SteamSettingPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i43.SteamSettingPage(),
      );
    },
    ChangeNickNamePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i44.ChangeNickNamePage(),
      );
    },
    MsgSettingPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i45.MsgSettingPage(),
      );
    },
    CustomerServiceCenterRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i46.CustomerServiceCenter(),
      );
    },
    AutoReceiveSettingRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i47.AutoReceiveSetting(),
      );
    },
    WalletPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i48.WalletPage(),
      );
    },
    WalletFlowLogPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i49.WalletFlowLogPage(),
      );
    },
    RechargeLogPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i50.RechargeLogPage(),
      );
    },
    WithdrawLogPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i51.WithdrawLogPage(),
      );
    },
    PromptPayPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<PromptPayPageRouteArgs>(
          orElse: () => PromptPayPageRouteArgs(
                qrcode: queryParams.optString('qrcode'),
                businessType: queryParams.optInt('businessType'),
                url: queryParams.optString('url'),
                currency: queryParams.optString('currency'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i52.PromptPayPage(
          args.qrcode,
          args.businessType,
          args.url,
          args.currency,
          key: args.key,
        ),
      );
    },
    TrueMoneyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TrueMoneyPageRouteArgs>(
          orElse: () => TrueMoneyPageRouteArgs(
                money: queryParams.get('money'),
                fee: queryParams.get('fee'),
                businessType: queryParams.optInt('businessType'),
                currency: queryParams.optString('currency'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i53.TrueMoneyPage(
          args.money,
          args.fee,
          args.businessType,
          args.currency,
          key: args.key,
        ),
      );
    },
    PayResultPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<PayResultPageRouteArgs>(
          orElse: () => PayResultPageRouteArgs(
              rechargeInfo: queryParams.get('rechargeInfo')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i54.PayResultPage(
          args.rechargeInfo,
          key: args.key,
        ),
      );
    },
    AddBankCardPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<AddBankCardPageRouteArgs>(
          orElse: () => AddBankCardPageRouteArgs(
                type: queryParams.optInt('type'),
                bankList: queryParams.get('bankList'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i55.AddBankCardPage(
          args.type,
          args.bankList,
          key: args.key,
        ),
      );
    },
    SteamLoginBrowserPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i56.SteamLoginBrowserPage(),
      );
    },
    BrowserPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<BrowserPageRouteArgs>(
          orElse: () =>
              BrowserPageRouteArgs(url: queryParams.optString('url')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i57.BrowserPage(
          key: args.key,
          url: args.url,
          title: args.title,
          useDocumentTitle: args.useDocumentTitle,
          useNavigationBar: args.useNavigationBar,
          useShortcutCloseButton: args.useShortcutCloseButton,
        ),
      );
    },
    BrowserTestPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i58.BrowserTestPage(),
      );
    },
    SteamWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SteamWebViewPageRouteArgs>(
          orElse: () => SteamWebViewPageRouteArgs(
                token: queryParams.optString('token'),
                title: queryParams.optString('title'),
                url: queryParams.optString('url'),
                initialCookies: queryParams.get('initialCookies'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i59.SteamWebViewPage(
          args.token,
          args.title,
          args.url,
          args.initialCookies,
          key: args.key,
        ),
      );
    },
    InvisibleSteamWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<InvisibleSteamWebViewPageRouteArgs>(
          orElse: () => InvisibleSteamWebViewPageRouteArgs(
                token: queryParams.optString('token'),
                title: queryParams.optString('title'),
                url: queryParams.optString('url'),
                initialCookies: queryParams.get('initialCookies'),
              ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i60.InvisibleSteamWebViewPage(
          args.token,
          args.title,
          args.url,
          args.initialCookies,
          key: args.key,
        ),
      );
    },
    InvisiblePaySolutionWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<InvisiblePaySolutionWebViewPageRouteArgs>(
          orElse: () => InvisiblePaySolutionWebViewPageRouteArgs(
              url: queryParams.optString('url')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i61.InvisiblePaySolutionWebViewPage(
          args.url,
          key: args.key,
        ),
      );
    },
    InvisiblePaySolutionTrueMoneyWebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args =
          routeData.argsAs<InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs>(
              orElse: () => InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs(
                    url: queryParams.optString('url'),
                    phone: queryParams.optString('phone'),
                  ));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i62.InvisiblePaySolutionTrueMoneyWebViewPage(
          args.url,
          args.phone,
          key: args.key,
        ),
      );
    },
    SteamTradeOfferUpdatePageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamTradeOfferUpdatePageRouteArgs>(
          orElse: () => const SteamTradeOfferUpdatePageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i63.SteamTradeOfferUpdatePage(
          key: args.key,
          steamId: args.steamId,
          showDialogWhenResult: args.showDialogWhenResult,
          visible: args.visible,
        ),
      );
    },
    SteamApiKeyUpdatePageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamApiKeyUpdatePageRouteArgs>(
          orElse: () => const SteamApiKeyUpdatePageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i64.SteamApiKeyUpdatePage(
          key: args.key,
          showDialogWhenResult: args.showDialogWhenResult,
          visible: args.visible,
        ),
      );
    },
    SteamInventoryUpdatePageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamInventoryUpdatePageRouteArgs>(
          orElse: () => const SteamInventoryUpdatePageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i65.SteamInventoryUpdatePage(
          key: args.key,
          steamId: args.steamId,
          readonly: args.readonly,
          showDialogWhenResult: args.showDialogWhenResult,
          visible: args.visible,
        ),
      );
    },
    SteamCookieUpdatePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i66.SteamCookieUpdatePage(),
      );
    },
    RevealSteamURLPageRoute.name: (routeData) {
      final args = routeData.argsAs<RevealSteamURLPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i67.RevealSteamURLPage(
          key: args.key,
          url: args.url,
          title: args.title,
        ),
      );
    },
    SteamTradeOfferHandlerPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamTradeOfferHandlerPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i68.SteamTradeOfferHandlerPage(
          key: args.key,
          url: args.url,
          visible: args.visible,
          title: args.title,
        ),
      );
    },
    WantCreationPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantCreationPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i69.WantCreationPage(
          key: args.key,
          marketHashName: args.marketHashName,
        ),
      );
    },
    WantDetailRoute.name: (routeData) {
      final args = routeData.argsAs<WantDetailRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i70.WantDetail(
          key: args.key,
          item: args.item,
          pageFrom: args.pageFrom,
        ),
      );
    },
    WantTabsPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantTabsPageRouteArgs>(
          orElse: () => const WantTabsPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i71.WantTabsPage(
          key: args.key,
          defaultTab: args.defaultTab,
        ),
      );
    },
    WantAccessoryPickerPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i72.WantAccessoryPickerPage(),
      );
    },
    SplashPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i73.SplashPage(),
      );
    },
    SignUpPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<SignUpPageRouteArgs>(
          orElse: () =>
              SignUpPageRouteArgs(accountInfo: queryParams.get('accountInfo')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i74.SignUpPage(
          args.accountInfo,
          key: args.key,
        ),
      );
    },
    GuideOnePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i75.GuideOnePage(),
      );
    },
    GuideTwoPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i76.GuideTwoPage(),
      );
    },
    SteamInfoPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i77.SteamInfoPage(),
      );
    },
    CollectionPageRoute.name: (routeData) {
      final args = routeData.argsAs<CollectionPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i78.CollectionPage(
          key: args.key,
          collectionType: args.collectionType,
        ),
      );
    },
    MerchantPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i79.MerchantPage(),
      );
    },
    ExchangeCodePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i80.ExchangeCodePage(),
      );
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i81.MessagesPage(
          key: args.key,
          messageType: args.messageType,
        ),
      );
    },
    BuyPayPageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i82.BuyPayPage(),
      );
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i83.IdentificationPage(
          key: args.key,
          params: args.params,
        ),
      );
    },
    TradeURLPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () =>
              TradeURLPageRouteArgs(url: queryParams.optString('url')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i84.TradeURLPage(
          args.url,
          key: args.key,
        ),
      );
    },
    ApiKeyPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () =>
              ApiKeyPageRouteArgs(apiKey: queryParams.optString('api_key')));
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i85.ApiKeyPage(
          args.apiKey,
          key: args.key,
        ),
      );
    },
    SafePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i86.SafePage(),
      );
    },
    VerifyCodePageRoute.name: (routeData) {
      final args = routeData.argsAs<VerifyCodePageRouteArgs>();
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i87.VerifyCodePage(
          key: args.key,
          phoneNumber: args.phoneNumber,
          onResult: args.onResult,
        ),
      );
    },
    PasswordSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<PasswordSettingPageRouteArgs>(
          orElse: () => const PasswordSettingPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i88.PasswordSettingPage(
          key: args.key,
          phoneNumber: args.phoneNumber,
          loginToken: args.loginToken,
        ),
      );
    },
    SearchIndexPageRoute.name: (routeData) {
      final args = routeData.argsAs<SearchIndexPageRouteArgs>(
          orElse: () => const SearchIndexPageRouteArgs());
      return _i94.MaterialPageX<String>(
        routeData: routeData,
        child: _i89.SearchIndexPage(
          key: args.key,
          getKeyWorkResult: args.getKeyWorkResult,
        ),
      );
    },
    HomePageRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i90.HomePage(),
      );
    },
    ShoppingMallRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i91.ShoppingMall(),
      );
    },
    StocksManagerPageRoute.name: (routeData) {
      final args = routeData.argsAs<StocksManagerPageRouteArgs>(
          orElse: () => const StocksManagerPageRouteArgs());
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: _i92.StocksManagerPage(
          key: args.key,
          defaultTab: args.defaultTab,
          asRootPage: args.asRootPage,
        ),
      );
    },
    MyselfRoute.name: (routeData) {
      return _i94.MaterialPageX<dynamic>(
        routeData: routeData,
        child: const _i93.Myself(),
      );
    },
  };

  @override
  List<_i94.RouteConfig> get routes => [
        _i94.RouteConfig(
          RootTabsPageRoute.name,
          path: '/',
          children: [
            _i94.RouteConfig(
              HomePageRoute.name,
              path: 'root-tabs-home',
              parent: RootTabsPageRoute.name,
            ),
            _i94.RouteConfig(
              ShoppingMallRoute.name,
              path: 'root-tabs-mall',
              parent: RootTabsPageRoute.name,
            ),
            _i94.RouteConfig(
              StocksManagerPageRoute.name,
              path: 'root-tabs-inventory',
              parent: RootTabsPageRoute.name,
              usesPathAsKey: true,
              guards: [authGuard],
            ),
            _i94.RouteConfig(
              MyselfRoute.name,
              path: 'root-tabs-myself',
              parent: RootTabsPageRoute.name,
            ),
          ],
        ),
        _i94.RouteConfig(
          PageSwitcherTestRoute.name,
          path: '/private/page-switcher-test',
        ),
        _i94.RouteConfig(
          TypeDetailPageRoute.name,
          path: '/market/type_detail',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          AccessoryCategoryDetailPageRoute.name,
          path: '/market/spu/page',
        ),
        _i94.RouteConfig(
          SecondaryDetailsRoute.name,
          path: '/market/sku/page',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SuitPageRoute.name,
          path: '/section/suit',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          TrendRankRoute.name,
          path: '/section/trend_rank',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          DiscountRankRoute.name,
          path: '/section/discount_rank',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          DemoSearchEnterPageRoute.name,
          path: '/demo/demoSearchEnter',
        ),
        _i94.RouteConfig(
          DemoSearchKeyWordPageRoute.name,
          path: '/demo/demoSearchKeyword',
        ),
        _i94.RouteConfig(
          DemoCustomTabBarPageRoute.name,
          path: '/demo/demoCustomTabBar',
        ),
        _i94.RouteConfig(
          AppDialogDemoPageRoute.name,
          path: '/demo/appDialogPage',
        ),
        _i94.RouteConfig(
          DemoTabAppBarPageRoute.name,
          path: '/demo/demoTabAppBarPage',
        ),
        _i94.RouteConfig(
          DemoNetImagePageRoute.name,
          path: '/demo/demoNetImagePage',
        ),
        _i94.RouteConfig(
          DemoScreenRotateRoute.name,
          path: '/demo/demoScreenRotate',
        ),
        _i94.RouteConfig(
          DemoShowGifPageRoute.name,
          path: '/demo/demoShowGifPage',
        ),
        _i94.RouteConfig(
          DemoSliverAppBarPageRoute.name,
          path: '/demo/demoSliverAppBarPage',
        ),
        _i94.RouteConfig(
          DemoIntlPageRoute.name,
          path: '/demo/demoIntlPage',
        ),
        _i94.RouteConfig(
          DemoPlaceholderPageRoute.name,
          path: '/demo/demoPlaceholderPage',
        ),
        _i94.RouteConfig(
          AsyncWidgetDemoPageRoute.name,
          path: '/demos/async',
        ),
        _i94.RouteConfig(
          LoginRoute.name,
          path: '/login',
        ),
        _i94.RouteConfig(
          LoginByPasswordPageRoute.name,
          path: '/loginByPassword',
        ),
        _i94.RouteConfig(
          TransactionQuotationAssistantPageRoute.name,
          path: '/tool/transactionQuotationAssistant',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamToSellPageRoute.name,
          path: '/stocks/steam',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ConfirmPricePageRoute.name,
          path: '/stocks/steam/sell/confirm',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SellingStockPageRoute.name,
          path: '/stocks/selling',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ModifyPricePageRoute.name,
          path: '/stocks/steam/sell/modify',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ShopSettingPageRoute.name,
          path: '/shop/setting',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BuyOrderPageRoute.name,
          path: '/orders/buy',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BuyOrderWaitingPayPageRoute.name,
          path: '/orders/buy/waiting_pay',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BuyOrderWaitingReceivePageRoute.name,
          path: '/orders/buy/waiting_receive',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BuyOrderWaitingSendTradePageRoute.name,
          path: '/orders/buy/waiting_send_trade',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SellOrderPageRoute.name,
          path: '/orders/sell',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SellOrderWaitingDeliverPageRoute.name,
          path: '/orders/sell/waiting_deliver',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          OrderDetailPageRoute.name,
          path: '/orders/:id',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SystemSettingPageRoute.name,
          path: '/setting',
        ),
        _i94.RouteConfig(
          AccountSettingPageRoute.name,
          path: '/setting/account',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SettingPushPageRoute.name,
          path: '/setting/push',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          AboutPageRoute.name,
          path: '/setting/about',
        ),
        _i94.RouteConfig(
          BindPhoneInputNumberPageRoute.name,
          path: '/setting/bind_phone_input_number',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BindPhoneInputCodePageRoute.name,
          path: '/setting/bind_phone_input_code',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          LanguageSettingRoute.name,
          path: '/setting/language',
        ),
        _i94.RouteConfig(
          SteamSettingPageRoute.name,
          path: '/setting/steam',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ChangeNickNamePageRoute.name,
          path: '/setting/changeNickNamePage',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          MsgSettingPageRoute.name,
          path: '/setting/msg',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          CustomerServiceCenterRoute.name,
          path: '/customer_service',
        ),
        _i94.RouteConfig(
          AutoReceiveSettingRoute.name,
          path: '/setting/auto_receive',
        ),
        _i94.RouteConfig(
          WalletPageRoute.name,
          path: '/my/wallet',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WalletFlowLogPageRoute.name,
          path: '/my/wallet/flow',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          RechargeLogPageRoute.name,
          path: '/my/wallet/charge',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WithdrawLogPageRoute.name,
          path: '/wallet/withdraw/log',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          PromptPayPageRoute.name,
          path: '/my/wallet/promptPay',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          TrueMoneyPageRoute.name,
          path: '/my/wallet/trueMoney',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          PayResultPageRoute.name,
          path: '/my/wallet/payResult',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          AddBankCardPageRoute.name,
          path: '/my/wallet/addBankCard',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamLoginBrowserPageRoute.name,
          path: '/browsers/login_by_steam',
        ),
        _i94.RouteConfig(
          BrowserPageRoute.name,
          path: '/browser',
        ),
        _i94.RouteConfig(
          BrowserTestPageRoute.name,
          path: '/browser/test',
        ),
        _i94.RouteConfig(
          SteamWebViewPageRoute.name,
          path: '/steamWebView',
        ),
        _i94.RouteConfig(
          InvisibleSteamWebViewPageRoute.name,
          path: '/invisibleSteamWebView',
        ),
        _i94.RouteConfig(
          InvisiblePaySolutionWebViewPageRoute.name,
          path: '/invisiblePaySolutionWebView',
        ),
        _i94.RouteConfig(
          InvisiblePaySolutionTrueMoneyWebViewPageRoute.name,
          path: '/invisiblePaySolutionTrueMoneyWebView',
        ),
        _i94.RouteConfig(
          SteamTradeOfferUpdatePageRoute.name,
          path: '/steam/update_trade_offer_link',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamApiKeyUpdatePageRoute.name,
          path: '/steam/update_api',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamInventoryUpdatePageRoute.name,
          path: '/steam/update_inventory',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamCookieUpdatePageRoute.name,
          path: '/steam/update_cookie',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          RevealSteamURLPageRoute.name,
          path: '/steam/reveal_url',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SteamTradeOfferHandlerPageRoute.name,
          path: '/steam/handle_trade_offer',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WantCreationPageRoute.name,
          path: '/want/launch',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WantDetailRoute.name,
          path: '/want/detail',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WantTabsPageRoute.name,
          path: '/my/want/tabs',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          WantAccessoryPickerPageRoute.name,
          path: '/my/want/receive',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SplashPageRoute.name,
          path: '/splashPage',
        ),
        _i94.RouteConfig(
          SignUpPageRoute.name,
          path: '/signup',
        ),
        _i94.RouteConfig(
          GuideOnePageRoute.name,
          path: '/guide/transaction/first',
        ),
        _i94.RouteConfig(
          GuideTwoPageRoute.name,
          path: '/guide/transaction/second',
        ),
        _i94.RouteConfig(
          SteamInfoPageRoute.name,
          path: '/register/steam_config',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          CollectionPageRoute.name,
          path: '/my/follow',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          MerchantPageRoute.name,
          path: '/my/merchant',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ExchangeCodePageRoute.name,
          path: '/my/exchange',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          MessagesPageRoute.name,
          path: '/my/messages',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          BuyPayPageRoute.name,
          path: '/my/buy/pay',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          IdentificationPageRoute.name,
          path: '/setting/identification',
        ),
        _i94.RouteConfig(
          TradeURLPageRoute.name,
          path: '/setting/steam/url',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          ApiKeyPageRoute.name,
          path: '/setting/steam/api',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          SafePageRoute.name,
          path: '/setting/safe',
          guards: [authGuard],
        ),
        _i94.RouteConfig(
          VerifyCodePageRoute.name,
          path: '/verify_code',
        ),
        _i94.RouteConfig(
          PasswordSettingPageRoute.name,
          path: '/setting/password',
        ),
        _i94.RouteConfig(
          SearchIndexPageRoute.name,
          path: '/search/page',
          guards: [authGuard],
        ),
      ];
}

/// generated route for
/// [_i1.RootTabsPage]
class RootTabsPageRoute extends _i94.PageRouteInfo<void> {
  const RootTabsPageRoute({List<_i94.PageRouteInfo>? children})
      : super(
          RootTabsPageRoute.name,
          path: '/',
          initialChildren: children,
        );

  static const String name = 'RootTabsPageRoute';
}

/// generated route for
/// [_i2.PageSwitcherTest]
class PageSwitcherTestRoute
    extends _i94.PageRouteInfo<PageSwitcherTestRouteArgs> {
  PageSwitcherTestRoute({_i95.Key? key})
      : super(
          PageSwitcherTestRoute.name,
          path: '/private/page-switcher-test',
          args: PageSwitcherTestRouteArgs(key: key),
        );

  static const String name = 'PageSwitcherTestRoute';
}

class PageSwitcherTestRouteArgs {
  const PageSwitcherTestRouteArgs({this.key});

  final _i95.Key? key;

  @override
  String toString() {
    return 'PageSwitcherTestRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i3.TypeDetailPage]
class TypeDetailPageRoute extends _i94.PageRouteInfo<TypeDetailPageRouteArgs> {
  TypeDetailPageRoute({
    _i95.Key? key,
    required String? shortcutsValue,
  }) : super(
          TypeDetailPageRoute.name,
          path: '/market/type_detail',
          args: TypeDetailPageRouteArgs(
            key: key,
            shortcutsValue: shortcutsValue,
          ),
          rawQueryParams: {'name': shortcutsValue},
        );

  static const String name = 'TypeDetailPageRoute';
}

class TypeDetailPageRouteArgs {
  const TypeDetailPageRouteArgs({
    this.key,
    required this.shortcutsValue,
  });

  final _i95.Key? key;

  final String? shortcutsValue;

  @override
  String toString() {
    return 'TypeDetailPageRouteArgs{key: $key, shortcutsValue: $shortcutsValue}';
  }
}

/// generated route for
/// [_i4.AccessoryCategoryDetailPage]
class AccessoryCategoryDetailPageRoute
    extends _i94.PageRouteInfo<AccessoryCategoryDetailPageRouteArgs> {
  AccessoryCategoryDetailPageRoute({
    _i95.Key? key,
    required String? marketHashName,
    String? activityCode,
    bool? zeroBuyActivity,
    String? defaultShowMenu,
  }) : super(
          AccessoryCategoryDetailPageRoute.name,
          path: '/market/spu/page',
          args: AccessoryCategoryDetailPageRouteArgs(
            key: key,
            marketHashName: marketHashName,
            activityCode: activityCode,
            zeroBuyActivity: zeroBuyActivity,
            defaultShowMenu: defaultShowMenu,
          ),
          rawQueryParams: {
            'name': marketHashName,
            'activity_code': activityCode,
            'default_show_menu': defaultShowMenu,
          },
        );

  static const String name = 'AccessoryCategoryDetailPageRoute';
}

class AccessoryCategoryDetailPageRouteArgs {
  const AccessoryCategoryDetailPageRouteArgs({
    this.key,
    required this.marketHashName,
    this.activityCode,
    this.zeroBuyActivity,
    this.defaultShowMenu,
  });

  final _i95.Key? key;

  final String? marketHashName;

  final String? activityCode;

  final bool? zeroBuyActivity;

  final String? defaultShowMenu;

  @override
  String toString() {
    return 'AccessoryCategoryDetailPageRouteArgs{key: $key, marketHashName: $marketHashName, activityCode: $activityCode, zeroBuyActivity: $zeroBuyActivity, defaultShowMenu: $defaultShowMenu}';
  }
}

/// generated route for
/// [_i5.SecondaryDetails]
class SecondaryDetailsRoute
    extends _i94.PageRouteInfo<SecondaryDetailsRouteArgs> {
  SecondaryDetailsRoute({
    _i95.Key? key,
    required String? appAsset,
    required String? hashName,
    required String? steamAppAsset,
    bool? fromMarket,
  }) : super(
          SecondaryDetailsRoute.name,
          path: '/market/sku/page',
          args: SecondaryDetailsRouteArgs(
            key: key,
            appAsset: appAsset,
            hashName: hashName,
            steamAppAsset: steamAppAsset,
            fromMarket: fromMarket,
          ),
          rawQueryParams: {
            'appAsset': appAsset,
            'hashName': hashName,
            'steamAppAsset': steamAppAsset,
          },
        );

  static const String name = 'SecondaryDetailsRoute';
}

class SecondaryDetailsRouteArgs {
  const SecondaryDetailsRouteArgs({
    this.key,
    required this.appAsset,
    required this.hashName,
    required this.steamAppAsset,
    this.fromMarket,
  });

  final _i95.Key? key;

  final String? appAsset;

  final String? hashName;

  final String? steamAppAsset;

  final bool? fromMarket;

  @override
  String toString() {
    return 'SecondaryDetailsRouteArgs{key: $key, appAsset: $appAsset, hashName: $hashName, steamAppAsset: $steamAppAsset, fromMarket: $fromMarket}';
  }
}

/// generated route for
/// [_i6.SuitPage]
class SuitPageRoute extends _i94.PageRouteInfo<void> {
  const SuitPageRoute()
      : super(
          SuitPageRoute.name,
          path: '/section/suit',
        );

  static const String name = 'SuitPageRoute';
}

/// generated route for
/// [_i7.TrendRank]
class TrendRankRoute extends _i94.PageRouteInfo<void> {
  const TrendRankRoute()
      : super(
          TrendRankRoute.name,
          path: '/section/trend_rank',
        );

  static const String name = 'TrendRankRoute';
}

/// generated route for
/// [_i8.DiscountRank]
class DiscountRankRoute extends _i94.PageRouteInfo<void> {
  const DiscountRankRoute()
      : super(
          DiscountRankRoute.name,
          path: '/section/discount_rank',
        );

  static const String name = 'DiscountRankRoute';
}

/// generated route for
/// [_i9.DemoSearchEnterPage]
class DemoSearchEnterPageRoute extends _i94.PageRouteInfo<void> {
  const DemoSearchEnterPageRoute()
      : super(
          DemoSearchEnterPageRoute.name,
          path: '/demo/demoSearchEnter',
        );

  static const String name = 'DemoSearchEnterPageRoute';
}

/// generated route for
/// [_i10.DemoSearchKeyWordPage]
class DemoSearchKeyWordPageRoute extends _i94.PageRouteInfo<void> {
  const DemoSearchKeyWordPageRoute()
      : super(
          DemoSearchKeyWordPageRoute.name,
          path: '/demo/demoSearchKeyword',
        );

  static const String name = 'DemoSearchKeyWordPageRoute';
}

/// generated route for
/// [_i11.DemoCustomTabBarPage]
class DemoCustomTabBarPageRoute extends _i94.PageRouteInfo<void> {
  const DemoCustomTabBarPageRoute()
      : super(
          DemoCustomTabBarPageRoute.name,
          path: '/demo/demoCustomTabBar',
        );

  static const String name = 'DemoCustomTabBarPageRoute';
}

/// generated route for
/// [_i12.AppDialogDemoPage]
class AppDialogDemoPageRoute
    extends _i94.PageRouteInfo<AppDialogDemoPageRouteArgs> {
  AppDialogDemoPageRoute({_i95.Key? key})
      : super(
          AppDialogDemoPageRoute.name,
          path: '/demo/appDialogPage',
          args: AppDialogDemoPageRouteArgs(key: key),
        );

  static const String name = 'AppDialogDemoPageRoute';
}

class AppDialogDemoPageRouteArgs {
  const AppDialogDemoPageRouteArgs({this.key});

  final _i95.Key? key;

  @override
  String toString() {
    return 'AppDialogDemoPageRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i13.DemoTabAppBarPage]
class DemoTabAppBarPageRoute extends _i94.PageRouteInfo<void> {
  const DemoTabAppBarPageRoute()
      : super(
          DemoTabAppBarPageRoute.name,
          path: '/demo/demoTabAppBarPage',
        );

  static const String name = 'DemoTabAppBarPageRoute';
}

/// generated route for
/// [_i14.DemoNetImagePage]
class DemoNetImagePageRoute extends _i94.PageRouteInfo<void> {
  const DemoNetImagePageRoute()
      : super(
          DemoNetImagePageRoute.name,
          path: '/demo/demoNetImagePage',
        );

  static const String name = 'DemoNetImagePageRoute';
}

/// generated route for
/// [_i15.DemoScreenRotate]
class DemoScreenRotateRoute extends _i94.PageRouteInfo<void> {
  const DemoScreenRotateRoute()
      : super(
          DemoScreenRotateRoute.name,
          path: '/demo/demoScreenRotate',
        );

  static const String name = 'DemoScreenRotateRoute';
}

/// generated route for
/// [_i16.DemoShowGifPage]
class DemoShowGifPageRoute extends _i94.PageRouteInfo<void> {
  const DemoShowGifPageRoute()
      : super(
          DemoShowGifPageRoute.name,
          path: '/demo/demoShowGifPage',
        );

  static const String name = 'DemoShowGifPageRoute';
}

/// generated route for
/// [_i17.DemoSliverAppBarPage]
class DemoSliverAppBarPageRoute extends _i94.PageRouteInfo<void> {
  const DemoSliverAppBarPageRoute()
      : super(
          DemoSliverAppBarPageRoute.name,
          path: '/demo/demoSliverAppBarPage',
        );

  static const String name = 'DemoSliverAppBarPageRoute';
}

/// generated route for
/// [_i18.DemoIntlPage]
class DemoIntlPageRoute extends _i94.PageRouteInfo<void> {
  const DemoIntlPageRoute()
      : super(
          DemoIntlPageRoute.name,
          path: '/demo/demoIntlPage',
        );

  static const String name = 'DemoIntlPageRoute';
}

/// generated route for
/// [_i19.DemoPlaceholderPage]
class DemoPlaceholderPageRoute extends _i94.PageRouteInfo<void> {
  const DemoPlaceholderPageRoute()
      : super(
          DemoPlaceholderPageRoute.name,
          path: '/demo/demoPlaceholderPage',
        );

  static const String name = 'DemoPlaceholderPageRoute';
}

/// generated route for
/// [_i20.AsyncWidgetDemoPage]
class AsyncWidgetDemoPageRoute extends _i94.PageRouteInfo<void> {
  const AsyncWidgetDemoPageRoute()
      : super(
          AsyncWidgetDemoPageRoute.name,
          path: '/demos/async',
        );

  static const String name = 'AsyncWidgetDemoPageRoute';
}

/// generated route for
/// [_i21.Login]
class LoginRoute extends _i94.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i95.Key? key,
    void Function({_i97.Account? user})? onResult,
    bool autoPop = true,
  }) : super(
          LoginRoute.name,
          path: '/login',
          args: LoginRouteArgs(
            key: key,
            onResult: onResult,
            autoPop: autoPop,
          ),
        );

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({
    this.key,
    this.onResult,
    this.autoPop = true,
  });

  final _i95.Key? key;

  final void Function({_i97.Account? user})? onResult;

  final bool autoPop;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, onResult: $onResult, autoPop: $autoPop}';
  }
}

/// generated route for
/// [_i22.LoginByPasswordPage]
class LoginByPasswordPageRoute
    extends _i94.PageRouteInfo<LoginByPasswordPageRouteArgs> {
  LoginByPasswordPageRoute({
    _i95.Key? key,
    void Function({_i97.Account? user})? onResult,
  }) : super(
          LoginByPasswordPageRoute.name,
          path: '/loginByPassword',
          args: LoginByPasswordPageRouteArgs(
            key: key,
            onResult: onResult,
          ),
        );

  static const String name = 'LoginByPasswordPageRoute';
}

class LoginByPasswordPageRouteArgs {
  const LoginByPasswordPageRouteArgs({
    this.key,
    this.onResult,
  });

  final _i95.Key? key;

  final void Function({_i97.Account? user})? onResult;

  @override
  String toString() {
    return 'LoginByPasswordPageRouteArgs{key: $key, onResult: $onResult}';
  }
}

/// generated route for
/// [_i23.TransactionQuotationAssistantPage]
class TransactionQuotationAssistantPageRoute extends _i94.PageRouteInfo<void> {
  const TransactionQuotationAssistantPageRoute()
      : super(
          TransactionQuotationAssistantPageRoute.name,
          path: '/tool/transactionQuotationAssistant',
        );

  static const String name = 'TransactionQuotationAssistantPageRoute';
}

/// generated route for
/// [_i24.SteamToSellPage]
class SteamToSellPageRoute extends _i94.PageRouteInfo<void> {
  const SteamToSellPageRoute()
      : super(
          SteamToSellPageRoute.name,
          path: '/stocks/steam',
        );

  static const String name = 'SteamToSellPageRoute';
}

/// generated route for
/// [_i25.ConfirmPricePage]
class ConfirmPricePageRoute
    extends _i94.PageRouteInfo<ConfirmPricePageRouteArgs> {
  ConfirmPricePageRoute({
    _i95.Key? key,
    required List<_i98.ModifyPriceStockDate> items,
    void Function()? onSuccess,
  }) : super(
          ConfirmPricePageRoute.name,
          path: '/stocks/steam/sell/confirm',
          args: ConfirmPricePageRouteArgs(
            key: key,
            items: items,
            onSuccess: onSuccess,
          ),
        );

  static const String name = 'ConfirmPricePageRoute';
}

class ConfirmPricePageRouteArgs {
  const ConfirmPricePageRouteArgs({
    this.key,
    required this.items,
    this.onSuccess,
  });

  final _i95.Key? key;

  final List<_i98.ModifyPriceStockDate> items;

  final void Function()? onSuccess;

  @override
  String toString() {
    return 'ConfirmPricePageRouteArgs{key: $key, items: $items, onSuccess: $onSuccess}';
  }
}

/// generated route for
/// [_i26.SellingStockPage]
class SellingStockPageRoute
    extends _i94.PageRouteInfo<SellingStockPageRouteArgs> {
  SellingStockPageRoute({
    _i95.Key? key,
    bool enableNavigationBar = false,
  }) : super(
          SellingStockPageRoute.name,
          path: '/stocks/selling',
          args: SellingStockPageRouteArgs(
            key: key,
            enableNavigationBar: enableNavigationBar,
          ),
        );

  static const String name = 'SellingStockPageRoute';
}

class SellingStockPageRouteArgs {
  const SellingStockPageRouteArgs({
    this.key,
    this.enableNavigationBar = false,
  });

  final _i95.Key? key;

  final bool enableNavigationBar;

  @override
  String toString() {
    return 'SellingStockPageRouteArgs{key: $key, enableNavigationBar: $enableNavigationBar}';
  }
}

/// generated route for
/// [_i27.ModifyPricePage]
class ModifyPricePageRoute
    extends _i94.PageRouteInfo<ModifyPricePageRouteArgs> {
  ModifyPricePageRoute({
    _i95.Key? key,
    required List<_i98.ModifyPriceStockDate> items,
  }) : super(
          ModifyPricePageRoute.name,
          path: '/stocks/steam/sell/modify',
          args: ModifyPricePageRouteArgs(
            key: key,
            items: items,
          ),
        );

  static const String name = 'ModifyPricePageRoute';
}

class ModifyPricePageRouteArgs {
  const ModifyPricePageRouteArgs({
    this.key,
    required this.items,
  });

  final _i95.Key? key;

  final List<_i98.ModifyPriceStockDate> items;

  @override
  String toString() {
    return 'ModifyPricePageRouteArgs{key: $key, items: $items}';
  }
}

/// generated route for
/// [_i28.ShopSettingPage]
class ShopSettingPageRoute
    extends _i94.PageRouteInfo<ShopSettingPageRouteArgs> {
  ShopSettingPageRoute({
    _i95.Key? key,
    _i99.PageNameEnum? fromPage,
  }) : super(
          ShopSettingPageRoute.name,
          path: '/shop/setting',
          args: ShopSettingPageRouteArgs(
            key: key,
            fromPage: fromPage,
          ),
        );

  static const String name = 'ShopSettingPageRoute';
}

class ShopSettingPageRouteArgs {
  const ShopSettingPageRouteArgs({
    this.key,
    this.fromPage,
  });

  final _i95.Key? key;

  final _i99.PageNameEnum? fromPage;

  @override
  String toString() {
    return 'ShopSettingPageRouteArgs{key: $key, fromPage: $fromPage}';
  }
}

/// generated route for
/// [_i29.BuyOrderPage]
class BuyOrderPageRoute extends _i94.PageRouteInfo<BuyOrderPageRouteArgs> {
  BuyOrderPageRoute({
    _i95.Key? key,
    bool? sendAllTradeOffer,
  }) : super(
          BuyOrderPageRoute.name,
          path: '/orders/buy',
          args: BuyOrderPageRouteArgs(
            key: key,
            sendAllTradeOffer: sendAllTradeOffer,
          ),
          rawQueryParams: {'send_all_trade_offer': sendAllTradeOffer},
        );

  static const String name = 'BuyOrderPageRoute';
}

class BuyOrderPageRouteArgs {
  const BuyOrderPageRouteArgs({
    this.key,
    this.sendAllTradeOffer,
  });

  final _i95.Key? key;

  final bool? sendAllTradeOffer;

  @override
  String toString() {
    return 'BuyOrderPageRouteArgs{key: $key, sendAllTradeOffer: $sendAllTradeOffer}';
  }
}

/// generated route for
/// [_i30.BuyOrderWaitingPayPage]
class BuyOrderWaitingPayPageRoute extends _i94.PageRouteInfo<void> {
  const BuyOrderWaitingPayPageRoute()
      : super(
          BuyOrderWaitingPayPageRoute.name,
          path: '/orders/buy/waiting_pay',
        );

  static const String name = 'BuyOrderWaitingPayPageRoute';
}

/// generated route for
/// [_i31.BuyOrderWaitingReceivePage]
class BuyOrderWaitingReceivePageRoute extends _i94.PageRouteInfo<void> {
  const BuyOrderWaitingReceivePageRoute()
      : super(
          BuyOrderWaitingReceivePageRoute.name,
          path: '/orders/buy/waiting_receive',
        );

  static const String name = 'BuyOrderWaitingReceivePageRoute';
}

/// generated route for
/// [_i32.BuyOrderWaitingSendTradePage]
class BuyOrderWaitingSendTradePageRoute extends _i94.PageRouteInfo<void> {
  const BuyOrderWaitingSendTradePageRoute()
      : super(
          BuyOrderWaitingSendTradePageRoute.name,
          path: '/orders/buy/waiting_send_trade',
        );

  static const String name = 'BuyOrderWaitingSendTradePageRoute';
}

/// generated route for
/// [_i33.SellOrderPage]
class SellOrderPageRoute extends _i94.PageRouteInfo<void> {
  const SellOrderPageRoute()
      : super(
          SellOrderPageRoute.name,
          path: '/orders/sell',
        );

  static const String name = 'SellOrderPageRoute';
}

/// generated route for
/// [_i34.SellOrderWaitingDeliverPage]
class SellOrderWaitingDeliverPageRoute extends _i94.PageRouteInfo<void> {
  const SellOrderWaitingDeliverPageRoute()
      : super(
          SellOrderWaitingDeliverPageRoute.name,
          path: '/orders/sell/waiting_deliver',
        );

  static const String name = 'SellOrderWaitingDeliverPageRoute';
}

/// generated route for
/// [_i35.OrderDetailPage]
class OrderDetailPageRoute
    extends _i94.PageRouteInfo<OrderDetailPageRouteArgs> {
  OrderDetailPageRoute({
    _i95.Key? key,
    required String orderId,
    _i99.PageNameEnum? pageFrom,
  }) : super(
          OrderDetailPageRoute.name,
          path: '/orders/:id',
          args: OrderDetailPageRouteArgs(
            key: key,
            orderId: orderId,
            pageFrom: pageFrom,
          ),
          rawPathParams: {'id': orderId},
        );

  static const String name = 'OrderDetailPageRoute';
}

class OrderDetailPageRouteArgs {
  const OrderDetailPageRouteArgs({
    this.key,
    required this.orderId,
    this.pageFrom,
  });

  final _i95.Key? key;

  final String orderId;

  final _i99.PageNameEnum? pageFrom;

  @override
  String toString() {
    return 'OrderDetailPageRouteArgs{key: $key, orderId: $orderId, pageFrom: $pageFrom}';
  }
}

/// generated route for
/// [_i36.SystemSettingPage]
class SystemSettingPageRoute extends _i94.PageRouteInfo<void> {
  const SystemSettingPageRoute()
      : super(
          SystemSettingPageRoute.name,
          path: '/setting',
        );

  static const String name = 'SystemSettingPageRoute';
}

/// generated route for
/// [_i37.AccountSettingPage]
class AccountSettingPageRoute extends _i94.PageRouteInfo<void> {
  const AccountSettingPageRoute()
      : super(
          AccountSettingPageRoute.name,
          path: '/setting/account',
        );

  static const String name = 'AccountSettingPageRoute';
}

/// generated route for
/// [_i38.SettingPushPage]
class SettingPushPageRoute extends _i94.PageRouteInfo<void> {
  const SettingPushPageRoute()
      : super(
          SettingPushPageRoute.name,
          path: '/setting/push',
        );

  static const String name = 'SettingPushPageRoute';
}

/// generated route for
/// [_i39.AboutPage]
class AboutPageRoute extends _i94.PageRouteInfo<void> {
  const AboutPageRoute()
      : super(
          AboutPageRoute.name,
          path: '/setting/about',
        );

  static const String name = 'AboutPageRoute';
}

/// generated route for
/// [_i40.BindPhoneInputNumberPage]
class BindPhoneInputNumberPageRoute
    extends _i94.PageRouteInfo<BindPhoneInputNumberPageRouteArgs> {
  BindPhoneInputNumberPageRoute({
    _i95.Key? key,
    required bool enableSkip,
  }) : super(
          BindPhoneInputNumberPageRoute.name,
          path: '/setting/bind_phone_input_number',
          args: BindPhoneInputNumberPageRouteArgs(
            key: key,
            enableSkip: enableSkip,
          ),
        );

  static const String name = 'BindPhoneInputNumberPageRoute';
}

class BindPhoneInputNumberPageRouteArgs {
  const BindPhoneInputNumberPageRouteArgs({
    this.key,
    required this.enableSkip,
  });

  final _i95.Key? key;

  final bool enableSkip;

  @override
  String toString() {
    return 'BindPhoneInputNumberPageRouteArgs{key: $key, enableSkip: $enableSkip}';
  }
}

/// generated route for
/// [_i41.BindPhoneInputCodePage]
class BindPhoneInputCodePageRoute
    extends _i94.PageRouteInfo<BindPhoneInputCodePageRouteArgs> {
  BindPhoneInputCodePageRoute({
    _i95.Key? key,
    required String countryCode,
    required String phoneNumber,
  }) : super(
          BindPhoneInputCodePageRoute.name,
          path: '/setting/bind_phone_input_code',
          args: BindPhoneInputCodePageRouteArgs(
            key: key,
            countryCode: countryCode,
            phoneNumber: phoneNumber,
          ),
        );

  static const String name = 'BindPhoneInputCodePageRoute';
}

class BindPhoneInputCodePageRouteArgs {
  const BindPhoneInputCodePageRouteArgs({
    this.key,
    required this.countryCode,
    required this.phoneNumber,
  });

  final _i95.Key? key;

  final String countryCode;

  final String phoneNumber;

  @override
  String toString() {
    return 'BindPhoneInputCodePageRouteArgs{key: $key, countryCode: $countryCode, phoneNumber: $phoneNumber}';
  }
}

/// generated route for
/// [_i42.LanguageSetting]
class LanguageSettingRoute extends _i94.PageRouteInfo<void> {
  const LanguageSettingRoute()
      : super(
          LanguageSettingRoute.name,
          path: '/setting/language',
        );

  static const String name = 'LanguageSettingRoute';
}

/// generated route for
/// [_i43.SteamSettingPage]
class SteamSettingPageRoute extends _i94.PageRouteInfo<void> {
  const SteamSettingPageRoute()
      : super(
          SteamSettingPageRoute.name,
          path: '/setting/steam',
        );

  static const String name = 'SteamSettingPageRoute';
}

/// generated route for
/// [_i44.ChangeNickNamePage]
class ChangeNickNamePageRoute extends _i94.PageRouteInfo<void> {
  const ChangeNickNamePageRoute()
      : super(
          ChangeNickNamePageRoute.name,
          path: '/setting/changeNickNamePage',
        );

  static const String name = 'ChangeNickNamePageRoute';
}

/// generated route for
/// [_i45.MsgSettingPage]
class MsgSettingPageRoute extends _i94.PageRouteInfo<void> {
  const MsgSettingPageRoute()
      : super(
          MsgSettingPageRoute.name,
          path: '/setting/msg',
        );

  static const String name = 'MsgSettingPageRoute';
}

/// generated route for
/// [_i46.CustomerServiceCenter]
class CustomerServiceCenterRoute extends _i94.PageRouteInfo<void> {
  const CustomerServiceCenterRoute()
      : super(
          CustomerServiceCenterRoute.name,
          path: '/customer_service',
        );

  static const String name = 'CustomerServiceCenterRoute';
}

/// generated route for
/// [_i47.AutoReceiveSetting]
class AutoReceiveSettingRoute extends _i94.PageRouteInfo<void> {
  const AutoReceiveSettingRoute()
      : super(
          AutoReceiveSettingRoute.name,
          path: '/setting/auto_receive',
        );

  static const String name = 'AutoReceiveSettingRoute';
}

/// generated route for
/// [_i48.WalletPage]
class WalletPageRoute extends _i94.PageRouteInfo<void> {
  const WalletPageRoute()
      : super(
          WalletPageRoute.name,
          path: '/my/wallet',
        );

  static const String name = 'WalletPageRoute';
}

/// generated route for
/// [_i49.WalletFlowLogPage]
class WalletFlowLogPageRoute extends _i94.PageRouteInfo<void> {
  const WalletFlowLogPageRoute()
      : super(
          WalletFlowLogPageRoute.name,
          path: '/my/wallet/flow',
        );

  static const String name = 'WalletFlowLogPageRoute';
}

/// generated route for
/// [_i50.RechargeLogPage]
class RechargeLogPageRoute extends _i94.PageRouteInfo<void> {
  const RechargeLogPageRoute()
      : super(
          RechargeLogPageRoute.name,
          path: '/my/wallet/charge',
        );

  static const String name = 'RechargeLogPageRoute';
}

/// generated route for
/// [_i51.WithdrawLogPage]
class WithdrawLogPageRoute extends _i94.PageRouteInfo<void> {
  const WithdrawLogPageRoute()
      : super(
          WithdrawLogPageRoute.name,
          path: '/wallet/withdraw/log',
        );

  static const String name = 'WithdrawLogPageRoute';
}

/// generated route for
/// [_i52.PromptPayPage]
class PromptPayPageRoute extends _i94.PageRouteInfo<PromptPayPageRouteArgs> {
  PromptPayPageRoute({
    required String? qrcode,
    required int? businessType,
    required String? url,
    required String? currency,
    _i95.Key? key,
  }) : super(
          PromptPayPageRoute.name,
          path: '/my/wallet/promptPay',
          args: PromptPayPageRouteArgs(
            qrcode: qrcode,
            businessType: businessType,
            url: url,
            currency: currency,
            key: key,
          ),
          rawQueryParams: {
            'qrcode': qrcode,
            'businessType': businessType,
            'url': url,
            'currency': currency,
          },
        );

  static const String name = 'PromptPayPageRoute';
}

class PromptPayPageRouteArgs {
  const PromptPayPageRouteArgs({
    required this.qrcode,
    required this.businessType,
    required this.url,
    required this.currency,
    this.key,
  });

  final String? qrcode;

  final int? businessType;

  final String? url;

  final String? currency;

  final _i95.Key? key;

  @override
  String toString() {
    return 'PromptPayPageRouteArgs{qrcode: $qrcode, businessType: $businessType, url: $url, currency: $currency, key: $key}';
  }
}

/// generated route for
/// [_i53.TrueMoneyPage]
class TrueMoneyPageRoute extends _i94.PageRouteInfo<TrueMoneyPageRouteArgs> {
  TrueMoneyPageRoute({
    required _i100.Decimal? money,
    required _i100.Decimal? fee,
    required int? businessType,
    required String? currency,
    _i95.Key? key,
  }) : super(
          TrueMoneyPageRoute.name,
          path: '/my/wallet/trueMoney',
          args: TrueMoneyPageRouteArgs(
            money: money,
            fee: fee,
            businessType: businessType,
            currency: currency,
            key: key,
          ),
          rawQueryParams: {
            'money': money,
            'fee': fee,
            'businessType': businessType,
            'currency': currency,
          },
        );

  static const String name = 'TrueMoneyPageRoute';
}

class TrueMoneyPageRouteArgs {
  const TrueMoneyPageRouteArgs({
    required this.money,
    required this.fee,
    required this.businessType,
    required this.currency,
    this.key,
  });

  final _i100.Decimal? money;

  final _i100.Decimal? fee;

  final int? businessType;

  final String? currency;

  final _i95.Key? key;

  @override
  String toString() {
    return 'TrueMoneyPageRouteArgs{money: $money, fee: $fee, businessType: $businessType, currency: $currency, key: $key}';
  }
}

/// generated route for
/// [_i54.PayResultPage]
class PayResultPageRoute extends _i94.PageRouteInfo<PayResultPageRouteArgs> {
  PayResultPageRoute({
    required _i97.Recharge? rechargeInfo,
    _i95.Key? key,
  }) : super(
          PayResultPageRoute.name,
          path: '/my/wallet/payResult',
          args: PayResultPageRouteArgs(
            rechargeInfo: rechargeInfo,
            key: key,
          ),
          rawQueryParams: {'rechargeInfo': rechargeInfo},
        );

  static const String name = 'PayResultPageRoute';
}

class PayResultPageRouteArgs {
  const PayResultPageRouteArgs({
    required this.rechargeInfo,
    this.key,
  });

  final _i97.Recharge? rechargeInfo;

  final _i95.Key? key;

  @override
  String toString() {
    return 'PayResultPageRouteArgs{rechargeInfo: $rechargeInfo, key: $key}';
  }
}

/// generated route for
/// [_i55.AddBankCardPage]
class AddBankCardPageRoute
    extends _i94.PageRouteInfo<AddBankCardPageRouteArgs> {
  AddBankCardPageRoute({
    required int? type,
    required List<_i97.Bank>? bankList,
    _i95.Key? key,
  }) : super(
          AddBankCardPageRoute.name,
          path: '/my/wallet/addBankCard',
          args: AddBankCardPageRouteArgs(
            type: type,
            bankList: bankList,
            key: key,
          ),
          rawQueryParams: {
            'type': type,
            'bankList': bankList,
          },
        );

  static const String name = 'AddBankCardPageRoute';
}

class AddBankCardPageRouteArgs {
  const AddBankCardPageRouteArgs({
    required this.type,
    required this.bankList,
    this.key,
  });

  final int? type;

  final List<_i97.Bank>? bankList;

  final _i95.Key? key;

  @override
  String toString() {
    return 'AddBankCardPageRouteArgs{type: $type, bankList: $bankList, key: $key}';
  }
}

/// generated route for
/// [_i56.SteamLoginBrowserPage]
class SteamLoginBrowserPageRoute extends _i94.PageRouteInfo<void> {
  const SteamLoginBrowserPageRoute()
      : super(
          SteamLoginBrowserPageRoute.name,
          path: '/browsers/login_by_steam',
        );

  static const String name = 'SteamLoginBrowserPageRoute';
}

/// generated route for
/// [_i57.BrowserPage]
class BrowserPageRoute extends _i94.PageRouteInfo<BrowserPageRouteArgs> {
  BrowserPageRoute({
    _i95.Key? key,
    required String? url,
    String? title,
    bool useDocumentTitle = true,
    bool useNavigationBar = true,
    bool useShortcutCloseButton = true,
  }) : super(
          BrowserPageRoute.name,
          path: '/browser',
          args: BrowserPageRouteArgs(
            key: key,
            url: url,
            title: title,
            useDocumentTitle: useDocumentTitle,
            useNavigationBar: useNavigationBar,
            useShortcutCloseButton: useShortcutCloseButton,
          ),
          rawQueryParams: {'url': url},
        );

  static const String name = 'BrowserPageRoute';
}

class BrowserPageRouteArgs {
  const BrowserPageRouteArgs({
    this.key,
    required this.url,
    this.title,
    this.useDocumentTitle = true,
    this.useNavigationBar = true,
    this.useShortcutCloseButton = true,
  });

  final _i95.Key? key;

  final String? url;

  final String? title;

  final bool useDocumentTitle;

  final bool useNavigationBar;

  final bool useShortcutCloseButton;

  @override
  String toString() {
    return 'BrowserPageRouteArgs{key: $key, url: $url, title: $title, useDocumentTitle: $useDocumentTitle, useNavigationBar: $useNavigationBar, useShortcutCloseButton: $useShortcutCloseButton}';
  }
}

/// generated route for
/// [_i58.BrowserTestPage]
class BrowserTestPageRoute extends _i94.PageRouteInfo<void> {
  const BrowserTestPageRoute()
      : super(
          BrowserTestPageRoute.name,
          path: '/browser/test',
        );

  static const String name = 'BrowserTestPageRoute';
}

/// generated route for
/// [_i59.SteamWebViewPage]
class SteamWebViewPageRoute
    extends _i94.PageRouteInfo<SteamWebViewPageRouteArgs> {
  SteamWebViewPageRoute({
    required String? token,
    required String? title,
    required String? url,
    required List<_i101.WebViewCookie>? initialCookies,
    _i95.Key? key,
  }) : super(
          SteamWebViewPageRoute.name,
          path: '/steamWebView',
          args: SteamWebViewPageRouteArgs(
            token: token,
            title: title,
            url: url,
            initialCookies: initialCookies,
            key: key,
          ),
          rawQueryParams: {
            'token': token,
            'title': title,
            'url': url,
            'initialCookies': initialCookies,
          },
        );

  static const String name = 'SteamWebViewPageRoute';
}

class SteamWebViewPageRouteArgs {
  const SteamWebViewPageRouteArgs({
    required this.token,
    required this.title,
    required this.url,
    required this.initialCookies,
    this.key,
  });

  final String? token;

  final String? title;

  final String? url;

  final List<_i101.WebViewCookie>? initialCookies;

  final _i95.Key? key;

  @override
  String toString() {
    return 'SteamWebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i60.InvisibleSteamWebViewPage]
class InvisibleSteamWebViewPageRoute
    extends _i94.PageRouteInfo<InvisibleSteamWebViewPageRouteArgs> {
  InvisibleSteamWebViewPageRoute({
    required String? token,
    required String? title,
    required String? url,
    required List<_i101.WebViewCookie>? initialCookies,
    _i95.Key? key,
  }) : super(
          InvisibleSteamWebViewPageRoute.name,
          path: '/invisibleSteamWebView',
          args: InvisibleSteamWebViewPageRouteArgs(
            token: token,
            title: title,
            url: url,
            initialCookies: initialCookies,
            key: key,
          ),
          rawQueryParams: {
            'token': token,
            'title': title,
            'url': url,
            'initialCookies': initialCookies,
          },
        );

  static const String name = 'InvisibleSteamWebViewPageRoute';
}

class InvisibleSteamWebViewPageRouteArgs {
  const InvisibleSteamWebViewPageRouteArgs({
    required this.token,
    required this.title,
    required this.url,
    required this.initialCookies,
    this.key,
  });

  final String? token;

  final String? title;

  final String? url;

  final List<_i101.WebViewCookie>? initialCookies;

  final _i95.Key? key;

  @override
  String toString() {
    return 'InvisibleSteamWebViewPageRouteArgs{token: $token, title: $title, url: $url, initialCookies: $initialCookies, key: $key}';
  }
}

/// generated route for
/// [_i61.InvisiblePaySolutionWebViewPage]
class InvisiblePaySolutionWebViewPageRoute
    extends _i94.PageRouteInfo<InvisiblePaySolutionWebViewPageRouteArgs> {
  InvisiblePaySolutionWebViewPageRoute({
    required String? url,
    _i95.Key? key,
  }) : super(
          InvisiblePaySolutionWebViewPageRoute.name,
          path: '/invisiblePaySolutionWebView',
          args: InvisiblePaySolutionWebViewPageRouteArgs(
            url: url,
            key: key,
          ),
          rawQueryParams: {'url': url},
        );

  static const String name = 'InvisiblePaySolutionWebViewPageRoute';
}

class InvisiblePaySolutionWebViewPageRouteArgs {
  const InvisiblePaySolutionWebViewPageRouteArgs({
    required this.url,
    this.key,
  });

  final String? url;

  final _i95.Key? key;

  @override
  String toString() {
    return 'InvisiblePaySolutionWebViewPageRouteArgs{url: $url, key: $key}';
  }
}

/// generated route for
/// [_i62.InvisiblePaySolutionTrueMoneyWebViewPage]
class InvisiblePaySolutionTrueMoneyWebViewPageRoute extends _i94
    .PageRouteInfo<InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs> {
  InvisiblePaySolutionTrueMoneyWebViewPageRoute({
    required String? url,
    required String? phone,
    _i95.Key? key,
  }) : super(
          InvisiblePaySolutionTrueMoneyWebViewPageRoute.name,
          path: '/invisiblePaySolutionTrueMoneyWebView',
          args: InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs(
            url: url,
            phone: phone,
            key: key,
          ),
          rawQueryParams: {
            'url': url,
            'phone': phone,
          },
        );

  static const String name = 'InvisiblePaySolutionTrueMoneyWebViewPageRoute';
}

class InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs {
  const InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs({
    required this.url,
    required this.phone,
    this.key,
  });

  final String? url;

  final String? phone;

  final _i95.Key? key;

  @override
  String toString() {
    return 'InvisiblePaySolutionTrueMoneyWebViewPageRouteArgs{url: $url, phone: $phone, key: $key}';
  }
}

/// generated route for
/// [_i63.SteamTradeOfferUpdatePage]
class SteamTradeOfferUpdatePageRoute
    extends _i94.PageRouteInfo<SteamTradeOfferUpdatePageRouteArgs> {
  SteamTradeOfferUpdatePageRoute({
    _i95.Key? key,
    String? steamId,
    bool showDialogWhenResult = true,
    bool visible = true,
  }) : super(
          SteamTradeOfferUpdatePageRoute.name,
          path: '/steam/update_trade_offer_link',
          args: SteamTradeOfferUpdatePageRouteArgs(
            key: key,
            steamId: steamId,
            showDialogWhenResult: showDialogWhenResult,
            visible: visible,
          ),
        );

  static const String name = 'SteamTradeOfferUpdatePageRoute';
}

class SteamTradeOfferUpdatePageRouteArgs {
  const SteamTradeOfferUpdatePageRouteArgs({
    this.key,
    this.steamId,
    this.showDialogWhenResult = true,
    this.visible = true,
  });

  final _i95.Key? key;

  final String? steamId;

  final bool showDialogWhenResult;

  final bool visible;

  @override
  String toString() {
    return 'SteamTradeOfferUpdatePageRouteArgs{key: $key, steamId: $steamId, showDialogWhenResult: $showDialogWhenResult, visible: $visible}';
  }
}

/// generated route for
/// [_i64.SteamApiKeyUpdatePage]
class SteamApiKeyUpdatePageRoute
    extends _i94.PageRouteInfo<SteamApiKeyUpdatePageRouteArgs> {
  SteamApiKeyUpdatePageRoute({
    _i95.Key? key,
    bool showDialogWhenResult = true,
    bool visible = true,
  }) : super(
          SteamApiKeyUpdatePageRoute.name,
          path: '/steam/update_api',
          args: SteamApiKeyUpdatePageRouteArgs(
            key: key,
            showDialogWhenResult: showDialogWhenResult,
            visible: visible,
          ),
        );

  static const String name = 'SteamApiKeyUpdatePageRoute';
}

class SteamApiKeyUpdatePageRouteArgs {
  const SteamApiKeyUpdatePageRouteArgs({
    this.key,
    this.showDialogWhenResult = true,
    this.visible = true,
  });

  final _i95.Key? key;

  final bool showDialogWhenResult;

  final bool visible;

  @override
  String toString() {
    return 'SteamApiKeyUpdatePageRouteArgs{key: $key, showDialogWhenResult: $showDialogWhenResult, visible: $visible}';
  }
}

/// generated route for
/// [_i65.SteamInventoryUpdatePage]
class SteamInventoryUpdatePageRoute
    extends _i94.PageRouteInfo<SteamInventoryUpdatePageRouteArgs> {
  SteamInventoryUpdatePageRoute({
    _i95.Key? key,
    String? steamId,
    bool readonly = false,
    bool showDialogWhenResult = true,
    bool visible = true,
  }) : super(
          SteamInventoryUpdatePageRoute.name,
          path: '/steam/update_inventory',
          args: SteamInventoryUpdatePageRouteArgs(
            key: key,
            steamId: steamId,
            readonly: readonly,
            showDialogWhenResult: showDialogWhenResult,
            visible: visible,
          ),
        );

  static const String name = 'SteamInventoryUpdatePageRoute';
}

class SteamInventoryUpdatePageRouteArgs {
  const SteamInventoryUpdatePageRouteArgs({
    this.key,
    this.steamId,
    this.readonly = false,
    this.showDialogWhenResult = true,
    this.visible = true,
  });

  final _i95.Key? key;

  final String? steamId;

  final bool readonly;

  final bool showDialogWhenResult;

  final bool visible;

  @override
  String toString() {
    return 'SteamInventoryUpdatePageRouteArgs{key: $key, steamId: $steamId, readonly: $readonly, showDialogWhenResult: $showDialogWhenResult, visible: $visible}';
  }
}

/// generated route for
/// [_i66.SteamCookieUpdatePage]
class SteamCookieUpdatePageRoute extends _i94.PageRouteInfo<void> {
  const SteamCookieUpdatePageRoute()
      : super(
          SteamCookieUpdatePageRoute.name,
          path: '/steam/update_cookie',
        );

  static const String name = 'SteamCookieUpdatePageRoute';
}

/// generated route for
/// [_i67.RevealSteamURLPage]
class RevealSteamURLPageRoute
    extends _i94.PageRouteInfo<RevealSteamURLPageRouteArgs> {
  RevealSteamURLPageRoute({
    _i95.Key? key,
    required String url,
    String? title,
  }) : super(
          RevealSteamURLPageRoute.name,
          path: '/steam/reveal_url',
          args: RevealSteamURLPageRouteArgs(
            key: key,
            url: url,
            title: title,
          ),
        );

  static const String name = 'RevealSteamURLPageRoute';
}

class RevealSteamURLPageRouteArgs {
  const RevealSteamURLPageRouteArgs({
    this.key,
    required this.url,
    this.title,
  });

  final _i95.Key? key;

  final String url;

  final String? title;

  @override
  String toString() {
    return 'RevealSteamURLPageRouteArgs{key: $key, url: $url, title: $title}';
  }
}

/// generated route for
/// [_i68.SteamTradeOfferHandlerPage]
class SteamTradeOfferHandlerPageRoute
    extends _i94.PageRouteInfo<SteamTradeOfferHandlerPageRouteArgs> {
  SteamTradeOfferHandlerPageRoute({
    _i95.Key? key,
    required String url,
    required bool visible,
    String? title,
  }) : super(
          SteamTradeOfferHandlerPageRoute.name,
          path: '/steam/handle_trade_offer',
          args: SteamTradeOfferHandlerPageRouteArgs(
            key: key,
            url: url,
            visible: visible,
            title: title,
          ),
        );

  static const String name = 'SteamTradeOfferHandlerPageRoute';
}

class SteamTradeOfferHandlerPageRouteArgs {
  const SteamTradeOfferHandlerPageRouteArgs({
    this.key,
    required this.url,
    required this.visible,
    this.title,
  });

  final _i95.Key? key;

  final String url;

  final bool visible;

  final String? title;

  @override
  String toString() {
    return 'SteamTradeOfferHandlerPageRouteArgs{key: $key, url: $url, visible: $visible, title: $title}';
  }
}

/// generated route for
/// [_i69.WantCreationPage]
class WantCreationPageRoute
    extends _i94.PageRouteInfo<WantCreationPageRouteArgs> {
  WantCreationPageRoute({
    _i95.Key? key,
    required String? marketHashName,
  }) : super(
          WantCreationPageRoute.name,
          path: '/want/launch',
          args: WantCreationPageRouteArgs(
            key: key,
            marketHashName: marketHashName,
          ),
        );

  static const String name = 'WantCreationPageRoute';
}

class WantCreationPageRouteArgs {
  const WantCreationPageRouteArgs({
    this.key,
    required this.marketHashName,
  });

  final _i95.Key? key;

  final String? marketHashName;

  @override
  String toString() {
    return 'WantCreationPageRouteArgs{key: $key, marketHashName: $marketHashName}';
  }
}

/// generated route for
/// [_i70.WantDetail]
class WantDetailRoute extends _i94.PageRouteInfo<WantDetailRouteArgs> {
  WantDetailRoute({
    _i95.Key? key,
    required _i97.Wanted item,
    _i99.PageNameEnum? pageFrom,
  }) : super(
          WantDetailRoute.name,
          path: '/want/detail',
          args: WantDetailRouteArgs(
            key: key,
            item: item,
            pageFrom: pageFrom,
          ),
        );

  static const String name = 'WantDetailRoute';
}

class WantDetailRouteArgs {
  const WantDetailRouteArgs({
    this.key,
    required this.item,
    this.pageFrom,
  });

  final _i95.Key? key;

  final _i97.Wanted item;

  final _i99.PageNameEnum? pageFrom;

  @override
  String toString() {
    return 'WantDetailRouteArgs{key: $key, item: $item, pageFrom: $pageFrom}';
  }
}

/// generated route for
/// [_i71.WantTabsPage]
class WantTabsPageRoute extends _i94.PageRouteInfo<WantTabsPageRouteArgs> {
  WantTabsPageRoute({
    _i95.Key? key,
    _i71.WantTabsPageTab defaultTab = _i71.WantTabsPageTab.launch,
  }) : super(
          WantTabsPageRoute.name,
          path: '/my/want/tabs',
          args: WantTabsPageRouteArgs(
            key: key,
            defaultTab: defaultTab,
          ),
        );

  static const String name = 'WantTabsPageRoute';
}

class WantTabsPageRouteArgs {
  const WantTabsPageRouteArgs({
    this.key,
    this.defaultTab = _i71.WantTabsPageTab.launch,
  });

  final _i95.Key? key;

  final _i71.WantTabsPageTab defaultTab;

  @override
  String toString() {
    return 'WantTabsPageRouteArgs{key: $key, defaultTab: $defaultTab}';
  }
}

/// generated route for
/// [_i72.WantAccessoryPickerPage]
class WantAccessoryPickerPageRoute extends _i94.PageRouteInfo<void> {
  const WantAccessoryPickerPageRoute()
      : super(
          WantAccessoryPickerPageRoute.name,
          path: '/my/want/receive',
        );

  static const String name = 'WantAccessoryPickerPageRoute';
}

/// generated route for
/// [_i73.SplashPage]
class SplashPageRoute extends _i94.PageRouteInfo<void> {
  const SplashPageRoute()
      : super(
          SplashPageRoute.name,
          path: '/splashPage',
        );

  static const String name = 'SplashPageRoute';
}

/// generated route for
/// [_i74.SignUpPage]
class SignUpPageRoute extends _i94.PageRouteInfo<SignUpPageRouteArgs> {
  SignUpPageRoute({
    required _i97.PackAccountRegedit? accountInfo,
    _i95.Key? key,
  }) : super(
          SignUpPageRoute.name,
          path: '/signup',
          args: SignUpPageRouteArgs(
            accountInfo: accountInfo,
            key: key,
          ),
          rawQueryParams: {'accountInfo': accountInfo},
        );

  static const String name = 'SignUpPageRoute';
}

class SignUpPageRouteArgs {
  const SignUpPageRouteArgs({
    required this.accountInfo,
    this.key,
  });

  final _i97.PackAccountRegedit? accountInfo;

  final _i95.Key? key;

  @override
  String toString() {
    return 'SignUpPageRouteArgs{accountInfo: $accountInfo, key: $key}';
  }
}

/// generated route for
/// [_i75.GuideOnePage]
class GuideOnePageRoute extends _i94.PageRouteInfo<void> {
  const GuideOnePageRoute()
      : super(
          GuideOnePageRoute.name,
          path: '/guide/transaction/first',
        );

  static const String name = 'GuideOnePageRoute';
}

/// generated route for
/// [_i76.GuideTwoPage]
class GuideTwoPageRoute extends _i94.PageRouteInfo<void> {
  const GuideTwoPageRoute()
      : super(
          GuideTwoPageRoute.name,
          path: '/guide/transaction/second',
        );

  static const String name = 'GuideTwoPageRoute';
}

/// generated route for
/// [_i77.SteamInfoPage]
class SteamInfoPageRoute extends _i94.PageRouteInfo<void> {
  const SteamInfoPageRoute()
      : super(
          SteamInfoPageRoute.name,
          path: '/register/steam_config',
        );

  static const String name = 'SteamInfoPageRoute';
}

/// generated route for
/// [_i78.CollectionPage]
class CollectionPageRoute extends _i94.PageRouteInfo<CollectionPageRouteArgs> {
  CollectionPageRoute({
    _i95.Key? key,
    required _i78.CollectionType collectionType,
  }) : super(
          CollectionPageRoute.name,
          path: '/my/follow',
          args: CollectionPageRouteArgs(
            key: key,
            collectionType: collectionType,
          ),
        );

  static const String name = 'CollectionPageRoute';
}

class CollectionPageRouteArgs {
  const CollectionPageRouteArgs({
    this.key,
    required this.collectionType,
  });

  final _i95.Key? key;

  final _i78.CollectionType collectionType;

  @override
  String toString() {
    return 'CollectionPageRouteArgs{key: $key, collectionType: $collectionType}';
  }
}

/// generated route for
/// [_i79.MerchantPage]
class MerchantPageRoute extends _i94.PageRouteInfo<void> {
  const MerchantPageRoute()
      : super(
          MerchantPageRoute.name,
          path: '/my/merchant',
        );

  static const String name = 'MerchantPageRoute';
}

/// generated route for
/// [_i80.ExchangeCodePage]
class ExchangeCodePageRoute extends _i94.PageRouteInfo<void> {
  const ExchangeCodePageRoute()
      : super(
          ExchangeCodePageRoute.name,
          path: '/my/exchange',
        );

  static const String name = 'ExchangeCodePageRoute';
}

/// generated route for
/// [_i81.MessagesPage]
class MessagesPageRoute extends _i94.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({
    _i95.Key? key,
    _i81.MessageType? messageType,
  }) : super(
          MessagesPageRoute.name,
          path: '/my/messages',
          args: MessagesPageRouteArgs(
            key: key,
            messageType: messageType,
          ),
        );

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({
    this.key,
    this.messageType,
  });

  final _i95.Key? key;

  final _i81.MessageType? messageType;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, messageType: $messageType}';
  }
}

/// generated route for
/// [_i82.BuyPayPage]
class BuyPayPageRoute extends _i94.PageRouteInfo<void> {
  const BuyPayPageRoute()
      : super(
          BuyPayPageRoute.name,
          path: '/my/buy/pay',
        );

  static const String name = 'BuyPayPageRoute';
}

/// generated route for
/// [_i83.IdentificationPage]
class IdentificationPageRoute
    extends _i94.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({
    _i95.Key? key,
    required bool params,
  }) : super(
          IdentificationPageRoute.name,
          path: '/setting/identification',
          args: IdentificationPageRouteArgs(
            key: key,
            params: params,
          ),
        );

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({
    this.key,
    required this.params,
  });

  final _i95.Key? key;

  final bool params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for
/// [_i84.TradeURLPage]
class TradeURLPageRoute extends _i94.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({
    required String? url,
    _i95.Key? key,
  }) : super(
          TradeURLPageRoute.name,
          path: '/setting/steam/url',
          args: TradeURLPageRouteArgs(
            url: url,
            key: key,
          ),
          rawQueryParams: {'url': url},
        );

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({
    required this.url,
    this.key,
  });

  final String? url;

  final _i95.Key? key;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{url: $url, key: $key}';
  }
}

/// generated route for
/// [_i85.ApiKeyPage]
class ApiKeyPageRoute extends _i94.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({
    required String? apiKey,
    _i95.Key? key,
  }) : super(
          ApiKeyPageRoute.name,
          path: '/setting/steam/api',
          args: ApiKeyPageRouteArgs(
            apiKey: apiKey,
            key: key,
          ),
          rawQueryParams: {'api_key': apiKey},
        );

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({
    required this.apiKey,
    this.key,
  });

  final String? apiKey;

  final _i95.Key? key;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{apiKey: $apiKey, key: $key}';
  }
}

/// generated route for
/// [_i86.SafePage]
class SafePageRoute extends _i94.PageRouteInfo<void> {
  const SafePageRoute()
      : super(
          SafePageRoute.name,
          path: '/setting/safe',
        );

  static const String name = 'SafePageRoute';
}

/// generated route for
/// [_i87.VerifyCodePage]
class VerifyCodePageRoute extends _i94.PageRouteInfo<VerifyCodePageRouteArgs> {
  VerifyCodePageRoute({
    _i95.Key? key,
    required String phoneNumber,
    void Function({_i97.Account? user})? onResult,
  }) : super(
          VerifyCodePageRoute.name,
          path: '/verify_code',
          args: VerifyCodePageRouteArgs(
            key: key,
            phoneNumber: phoneNumber,
            onResult: onResult,
          ),
        );

  static const String name = 'VerifyCodePageRoute';
}

class VerifyCodePageRouteArgs {
  const VerifyCodePageRouteArgs({
    this.key,
    required this.phoneNumber,
    this.onResult,
  });

  final _i95.Key? key;

  final String phoneNumber;

  final void Function({_i97.Account? user})? onResult;

  @override
  String toString() {
    return 'VerifyCodePageRouteArgs{key: $key, phoneNumber: $phoneNumber, onResult: $onResult}';
  }
}

/// generated route for
/// [_i88.PasswordSettingPage]
class PasswordSettingPageRoute
    extends _i94.PageRouteInfo<PasswordSettingPageRouteArgs> {
  PasswordSettingPageRoute({
    _i95.Key? key,
    String? phoneNumber,
    String? loginToken,
  }) : super(
          PasswordSettingPageRoute.name,
          path: '/setting/password',
          args: PasswordSettingPageRouteArgs(
            key: key,
            phoneNumber: phoneNumber,
            loginToken: loginToken,
          ),
        );

  static const String name = 'PasswordSettingPageRoute';
}

class PasswordSettingPageRouteArgs {
  const PasswordSettingPageRouteArgs({
    this.key,
    this.phoneNumber,
    this.loginToken,
  });

  final _i95.Key? key;

  final String? phoneNumber;

  final String? loginToken;

  @override
  String toString() {
    return 'PasswordSettingPageRouteArgs{key: $key, phoneNumber: $phoneNumber, loginToken: $loginToken}';
  }
}

/// generated route for
/// [_i89.SearchIndexPage]
class SearchIndexPageRoute
    extends _i94.PageRouteInfo<SearchIndexPageRouteArgs> {
  SearchIndexPageRoute({
    _i95.Key? key,
    bool? getKeyWorkResult,
  }) : super(
          SearchIndexPageRoute.name,
          path: '/search/page',
          args: SearchIndexPageRouteArgs(
            key: key,
            getKeyWorkResult: getKeyWorkResult,
          ),
        );

  static const String name = 'SearchIndexPageRoute';
}

class SearchIndexPageRouteArgs {
  const SearchIndexPageRouteArgs({
    this.key,
    this.getKeyWorkResult,
  });

  final _i95.Key? key;

  final bool? getKeyWorkResult;

  @override
  String toString() {
    return 'SearchIndexPageRouteArgs{key: $key, getKeyWorkResult: $getKeyWorkResult}';
  }
}

/// generated route for
/// [_i90.HomePage]
class HomePageRoute extends _i94.PageRouteInfo<void> {
  const HomePageRoute()
      : super(
          HomePageRoute.name,
          path: 'root-tabs-home',
        );

  static const String name = 'HomePageRoute';
}

/// generated route for
/// [_i91.ShoppingMall]
class ShoppingMallRoute extends _i94.PageRouteInfo<void> {
  const ShoppingMallRoute()
      : super(
          ShoppingMallRoute.name,
          path: 'root-tabs-mall',
        );

  static const String name = 'ShoppingMallRoute';
}

/// generated route for
/// [_i92.StocksManagerPage]
class StocksManagerPageRoute
    extends _i94.PageRouteInfo<StocksManagerPageRouteArgs> {
  StocksManagerPageRoute({
    _i95.Key? key,
    _i92.StocksManagerPageTab defaultTab = _i92.StocksManagerPageTab.stocks,
    bool asRootPage = false,
  }) : super(
          StocksManagerPageRoute.name,
          path: 'root-tabs-inventory',
          args: StocksManagerPageRouteArgs(
            key: key,
            defaultTab: defaultTab,
            asRootPage: asRootPage,
          ),
        );

  static const String name = 'StocksManagerPageRoute';
}

class StocksManagerPageRouteArgs {
  const StocksManagerPageRouteArgs({
    this.key,
    this.defaultTab = _i92.StocksManagerPageTab.stocks,
    this.asRootPage = false,
  });

  final _i95.Key? key;

  final _i92.StocksManagerPageTab defaultTab;

  final bool asRootPage;

  @override
  String toString() {
    return 'StocksManagerPageRouteArgs{key: $key, defaultTab: $defaultTab, asRootPage: $asRootPage}';
  }
}

/// generated route for
/// [_i93.Myself]
class MyselfRoute extends _i94.PageRouteInfo<void> {
  const MyselfRoute()
      : super(
          MyselfRoute.name,
          path: 'root-tabs-myself',
        );

  static const String name = 'MyselfRoute';
}
