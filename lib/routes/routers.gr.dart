// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i33;
import 'package:flutter/cupertino.dart' as _i36;
import 'package:flutter/material.dart' as _i34;

import '../pages/AppMain/AppMain.dart' as _i1;
import '../pages/help/help_center.dart' as _i6;
import '../pages/help/help_detail.dart' as _i7;
import '../pages/Login/Login.dart' as _i3;
import '../pages/myself/buy_log.dart' as _i15;
import '../pages/myself/buy_offer.dart' as _i14;
import '../pages/myself/buy_pay.dart' as _i13;
import '../pages/myself/follow_class.dart' as _i11;
import '../pages/myself/follow_market.dart' as _i10;
import '../pages/myself/messages.dart' as _i12;
import '../pages/myself/myself.dart' as _i8;
import '../pages/myself/sell_ing.dart' as _i18;
import '../pages/myself/sell_log.dart' as _i19;
import '../pages/myself/sell_sending.dart' as _i17;
import '../pages/myself/sells.dart' as _i16;
import '../pages/myself/wallet.dart' as _i9;
import '../pages/myself/want_launch.dart' as _i22;
import '../pages/myself/want_log.dart' as _i23;
import '../pages/myself/want_recv.dart' as _i20;
import '../pages/myself/wanting.dart' as _i21;
import '../pages/settings/about.dart' as _i5;
import '../pages/settings/api_key.dart' as _i27;
import '../pages/settings/identification.dart' as _i24;
import '../pages/settings/msg_setting.dart' as _i29;
import '../pages/settings/safe_setting.dart' as _i30;
import '../pages/settings/seller.dart' as _i32;
import '../pages/settings/steam_setting.dart' as _i25;
import '../pages/settings/system_setting.dart' as _i28;
import '../pages/settings/trade_url.dart' as _i26;
import '../pages/settings/wechat.dart' as _i31;
import '../pages/SplashPage/SplashPage.dart' as _i4;
import '../widgets/webview_page.dart' as _i2;
import 'routers.dart' as _i35;

class AppRouter extends _i33.RootStackRouter {
  AppRouter(
      {_i34.GlobalKey<_i34.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i35.AuthGuard authGuard;

  @override
  final Map<String, _i33.PageFactory> pagesMap = {
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.AppMain(key: args.key, params: args.params));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              title: queryParams.optString('title'),
              url: queryParams.optString('url')));
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i2.WebViewPage(args.title, args.url, key: args.key));
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i3.Login(key: args.key, params: args.params));
    },
    SplashPageRoute.name: (routeData) {
      final args = routeData.argsAs<SplashPageRouteArgs>(
          orElse: () => const SplashPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i4.SplashPage(key: args.key));
    },
    AboutPageRoute.name: (routeData) {
      final args = routeData.argsAs<AboutPageRouteArgs>(
          orElse: () => const AboutPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.AboutPage(key: args.key));
    },
    HelpCenterRoute.name: (routeData) {
      final args = routeData.argsAs<HelpCenterRouteArgs>(
          orElse: () => const HelpCenterRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i6.HelpCenter(key: args.key));
    },
    HelpDetailRoute.name: (routeData) {
      final args = routeData.argsAs<HelpDetailRouteArgs>();
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i7.HelpDetail(key: args.key, idx: args.idx));
    },
    MyselfRoute.name: (routeData) {
      final args = routeData.argsAs<MyselfRouteArgs>(
          orElse: () => const MyselfRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i8.Myself(key: args.key));
    },
    WalletPageRoute.name: (routeData) {
      final args = routeData.argsAs<WalletPageRouteArgs>(
          orElse: () => const WalletPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i9.WalletPage(key: args.key, params: args.params));
    },
    FollowMarketPageRoute.name: (routeData) {
      final args = routeData.argsAs<FollowMarketPageRouteArgs>(
          orElse: () => const FollowMarketPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i10.FollowMarketPage(key: args.key, params: args.params));
    },
    FollowClassPageRoute.name: (routeData) {
      final args = routeData.argsAs<FollowClassPageRouteArgs>(
          orElse: () => const FollowClassPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i11.FollowClassPage(key: args.key, params: args.params));
    },
    MessagesPageRoute.name: (routeData) {
      final args = routeData.argsAs<MessagesPageRouteArgs>(
          orElse: () => const MessagesPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i12.MessagesPage(key: args.key, params: args.params));
    },
    BuyPayPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyPayPageRouteArgs>(
          orElse: () => const BuyPayPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i13.BuyPayPage(key: args.key, params: args.params));
    },
    BuyOfferPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyOfferPageRouteArgs>(
          orElse: () => const BuyOfferPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i14.BuyOfferPage(key: args.key, params: args.params));
    },
    BuyLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<BuyLogPageRouteArgs>(
          orElse: () => const BuyLogPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i15.BuyLogPage(key: args.key, params: args.params));
    },
    SellsPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellsPageRouteArgs>(
          orElse: () => const SellsPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i16.SellsPage(key: args.key, params: args.params));
    },
    SellSendingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellSendingPageRouteArgs>(
          orElse: () => const SellSendingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i17.SellSendingPage(key: args.key, params: args.params));
    },
    SellingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellingPageRouteArgs>(
          orElse: () => const SellingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i18.SellingPage(key: args.key, params: args.params));
    },
    SellLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellLogPageRouteArgs>(
          orElse: () => const SellLogPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i19.SellLogPage(key: args.key, params: args.params));
    },
    WantRecvPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantRecvPageRouteArgs>(
          orElse: () => const WantRecvPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i20.WantRecvPage(key: args.key, params: args.params));
    },
    WantingPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantingPageRouteArgs>(
          orElse: () => const WantingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i21.WantingPage(key: args.key, params: args.params));
    },
    WantLaunchPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLaunchPageRouteArgs>(
          orElse: () => const WantLaunchPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i22.WantLaunchPage(key: args.key, params: args.params));
    },
    WantLogPageRoute.name: (routeData) {
      final args = routeData.argsAs<WantLogPageRouteArgs>(
          orElse: () => const WantLogPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i23.WantLogPage(key: args.key, params: args.params));
    },
    IdentificationPageRoute.name: (routeData) {
      final args = routeData.argsAs<IdentificationPageRouteArgs>(
          orElse: () => const IdentificationPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i24.IdentificationPage(key: args.key, params: args.params));
    },
    SteamSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SteamSettingPageRouteArgs>(
          orElse: () => const SteamSettingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i25.SteamSettingPage(key: args.key, params: args.params));
    },
    TradeURLPageRoute.name: (routeData) {
      final args = routeData.argsAs<TradeURLPageRouteArgs>(
          orElse: () => const TradeURLPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i26.TradeURLPage(key: args.key, params: args.params));
    },
    ApiKeyPageRoute.name: (routeData) {
      final args = routeData.argsAs<ApiKeyPageRouteArgs>(
          orElse: () => const ApiKeyPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i27.ApiKeyPage(key: args.key, params: args.params));
    },
    SystemSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<SystemSettingPageRouteArgs>(
          orElse: () => const SystemSettingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i28.SystemSettingPage(key: args.key));
    },
    MsgSettingPageRoute.name: (routeData) {
      final args = routeData.argsAs<MsgSettingPageRouteArgs>(
          orElse: () => const MsgSettingPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i29.MsgSettingPage(key: args.key, params: args.params));
    },
    SafePageRoute.name: (routeData) {
      final args = routeData.argsAs<SafePageRouteArgs>(
          orElse: () => const SafePageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData, child: _i30.SafePage(key: args.key));
    },
    WechatPageRoute.name: (routeData) {
      final args = routeData.argsAs<WechatPageRouteArgs>(
          orElse: () => const WechatPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i31.WechatPage(key: args.key, params: args.params));
    },
    SellerPageRoute.name: (routeData) {
      final args = routeData.argsAs<SellerPageRouteArgs>(
          orElse: () => const SellerPageRouteArgs());
      return _i33.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i32.SellerPage(key: args.key, params: args.params));
    }
  };

  @override
  List<_i33.RouteConfig> get routes => [
        _i33.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i33.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i33.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i33.RouteConfig(LoginRoute.name, path: '/login'),
        _i33.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i33.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i33.RouteConfig(HelpCenterRoute.name, path: '/help'),
        _i33.RouteConfig(HelpDetailRoute.name, path: '/help/detail'),
        _i33.RouteConfig(MyselfRoute.name,
            path: '/myself', guards: [authGuard]),
        _i33.RouteConfig(WalletPageRoute.name,
            path: '/my/wallet', guards: [authGuard]),
        _i33.RouteConfig(FollowMarketPageRoute.name,
            path: '/my/follow/market', guards: [authGuard]),
        _i33.RouteConfig(FollowClassPageRoute.name,
            path: '/my/follow/class', guards: [authGuard]),
        _i33.RouteConfig(MessagesPageRoute.name,
            path: '/my/messages', guards: [authGuard]),
        _i33.RouteConfig(BuyPayPageRoute.name,
            path: '/my/buy/pay', guards: [authGuard]),
        _i33.RouteConfig(BuyOfferPageRoute.name,
            path: '/my/buy/offer', guards: [authGuard]),
        _i33.RouteConfig(BuyLogPageRoute.name,
            path: '/my/buy/log', guards: [authGuard]),
        _i33.RouteConfig(SellsPageRoute.name,
            path: '/my/sells', guards: [authGuard]),
        _i33.RouteConfig(SellSendingPageRoute.name,
            path: '/my/sell/sending', guards: [authGuard]),
        _i33.RouteConfig(SellingPageRoute.name,
            path: '/my/sell/ing', guards: [authGuard]),
        _i33.RouteConfig(SellLogPageRoute.name,
            path: '/my/sell/log', guards: [authGuard]),
        _i33.RouteConfig(WantRecvPageRoute.name,
            path: '/my/want/recv', guards: [authGuard]),
        _i33.RouteConfig(WantingPageRoute.name,
            path: '/my/want/ing', guards: [authGuard]),
        _i33.RouteConfig(WantLaunchPageRoute.name,
            path: '/my/want/launch', guards: [authGuard]),
        _i33.RouteConfig(WantLogPageRoute.name,
            path: '/my/want/log', guards: [authGuard]),
        _i33.RouteConfig(IdentificationPageRoute.name,
            path: '/settings/identification', guards: [authGuard]),
        _i33.RouteConfig(SteamSettingPageRoute.name,
            path: '/settings/steam', guards: [authGuard]),
        _i33.RouteConfig(TradeURLPageRoute.name,
            path: '/settings/steam/url', guards: [authGuard]),
        _i33.RouteConfig(ApiKeyPageRoute.name,
            path: '/settings/steam/api', guards: [authGuard]),
        _i33.RouteConfig(SystemSettingPageRoute.name,
            path: '/my/settings', guards: [authGuard]),
        _i33.RouteConfig(MsgSettingPageRoute.name,
            path: '/settings/msg', guards: [authGuard]),
        _i33.RouteConfig(SafePageRoute.name,
            path: '/settings/safe', guards: [authGuard]),
        _i33.RouteConfig(WechatPageRoute.name,
            path: '/settings/wechat', guards: [authGuard]),
        _i33.RouteConfig(SellerPageRoute.name,
            path: '/settings/seller', guards: [authGuard])
      ];
}

/// generated route for [_i1.AppMain]
class AppMainRoute extends _i33.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/appMain', args: AppMainRouteArgs(key: key, params: params));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'AppMainRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i2.WebViewPage]
class WebViewPageRoute extends _i33.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? title, required String? url, _i36.Key? key})
      : super(name,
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

  final _i36.Key? key;

  @override
  String toString() {
    return 'WebViewPageRouteArgs{title: $title, url: $url, key: $key}';
  }
}

/// generated route for [_i3.Login]
class LoginRoute extends _i33.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/login', args: LoginRouteArgs(key: key, params: params));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i4.SplashPage]
class SplashPageRoute extends _i33.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({_i36.Key? key})
      : super(name, path: '/splashPage', args: SplashPageRouteArgs(key: key));

  static const String name = 'SplashPageRoute';
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'SplashPageRouteArgs{key: $key}';
  }
}

/// generated route for [_i5.AboutPage]
class AboutPageRoute extends _i33.PageRouteInfo<AboutPageRouteArgs> {
  AboutPageRoute({_i36.Key? key})
      : super(name,
            path: '/myself/settings/about', args: AboutPageRouteArgs(key: key));

  static const String name = 'AboutPageRoute';
}

class AboutPageRouteArgs {
  const AboutPageRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'AboutPageRouteArgs{key: $key}';
  }
}

/// generated route for [_i6.HelpCenter]
class HelpCenterRoute extends _i33.PageRouteInfo<HelpCenterRouteArgs> {
  HelpCenterRoute({_i36.Key? key})
      : super(name, path: '/help', args: HelpCenterRouteArgs(key: key));

  static const String name = 'HelpCenterRoute';
}

class HelpCenterRouteArgs {
  const HelpCenterRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'HelpCenterRouteArgs{key: $key}';
  }
}

/// generated route for [_i7.HelpDetail]
class HelpDetailRoute extends _i33.PageRouteInfo<HelpDetailRouteArgs> {
  HelpDetailRoute({_i36.Key? key, required int idx})
      : super(name,
            path: '/help/detail',
            args: HelpDetailRouteArgs(key: key, idx: idx));

  static const String name = 'HelpDetailRoute';
}

class HelpDetailRouteArgs {
  const HelpDetailRouteArgs({this.key, required this.idx});

  final _i36.Key? key;

  final int idx;

  @override
  String toString() {
    return 'HelpDetailRouteArgs{key: $key, idx: $idx}';
  }
}

/// generated route for [_i8.Myself]
class MyselfRoute extends _i33.PageRouteInfo<MyselfRouteArgs> {
  MyselfRoute({_i36.Key? key})
      : super(name, path: '/myself', args: MyselfRouteArgs(key: key));

  static const String name = 'MyselfRoute';
}

class MyselfRouteArgs {
  const MyselfRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'MyselfRouteArgs{key: $key}';
  }
}

/// generated route for [_i9.WalletPage]
class WalletPageRoute extends _i33.PageRouteInfo<WalletPageRouteArgs> {
  WalletPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/wallet',
            args: WalletPageRouteArgs(key: key, params: params));

  static const String name = 'WalletPageRoute';
}

class WalletPageRouteArgs {
  const WalletPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WalletPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i10.FollowMarketPage]
class FollowMarketPageRoute
    extends _i33.PageRouteInfo<FollowMarketPageRouteArgs> {
  FollowMarketPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/follow/market',
            args: FollowMarketPageRouteArgs(key: key, params: params));

  static const String name = 'FollowMarketPageRoute';
}

class FollowMarketPageRouteArgs {
  const FollowMarketPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'FollowMarketPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i11.FollowClassPage]
class FollowClassPageRoute
    extends _i33.PageRouteInfo<FollowClassPageRouteArgs> {
  FollowClassPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/follow/class',
            args: FollowClassPageRouteArgs(key: key, params: params));

  static const String name = 'FollowClassPageRoute';
}

class FollowClassPageRouteArgs {
  const FollowClassPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'FollowClassPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i12.MessagesPage]
class MessagesPageRoute extends _i33.PageRouteInfo<MessagesPageRouteArgs> {
  MessagesPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/messages',
            args: MessagesPageRouteArgs(key: key, params: params));

  static const String name = 'MessagesPageRoute';
}

class MessagesPageRouteArgs {
  const MessagesPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MessagesPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i13.BuyPayPage]
class BuyPayPageRoute extends _i33.PageRouteInfo<BuyPayPageRouteArgs> {
  BuyPayPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/buy/pay',
            args: BuyPayPageRouteArgs(key: key, params: params));

  static const String name = 'BuyPayPageRoute';
}

class BuyPayPageRouteArgs {
  const BuyPayPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyPayPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i14.BuyOfferPage]
class BuyOfferPageRoute extends _i33.PageRouteInfo<BuyOfferPageRouteArgs> {
  BuyOfferPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/buy/offer',
            args: BuyOfferPageRouteArgs(key: key, params: params));

  static const String name = 'BuyOfferPageRoute';
}

class BuyOfferPageRouteArgs {
  const BuyOfferPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyOfferPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i15.BuyLogPage]
class BuyLogPageRoute extends _i33.PageRouteInfo<BuyLogPageRouteArgs> {
  BuyLogPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/buy/log',
            args: BuyLogPageRouteArgs(key: key, params: params));

  static const String name = 'BuyLogPageRoute';
}

class BuyLogPageRouteArgs {
  const BuyLogPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'BuyLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i16.SellsPage]
class SellsPageRoute extends _i33.PageRouteInfo<SellsPageRouteArgs> {
  SellsPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/sells',
            args: SellsPageRouteArgs(key: key, params: params));

  static const String name = 'SellsPageRoute';
}

class SellsPageRouteArgs {
  const SellsPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellsPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i17.SellSendingPage]
class SellSendingPageRoute
    extends _i33.PageRouteInfo<SellSendingPageRouteArgs> {
  SellSendingPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/sell/sending',
            args: SellSendingPageRouteArgs(key: key, params: params));

  static const String name = 'SellSendingPageRoute';
}

class SellSendingPageRouteArgs {
  const SellSendingPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellSendingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i18.SellingPage]
class SellingPageRoute extends _i33.PageRouteInfo<SellingPageRouteArgs> {
  SellingPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/sell/ing',
            args: SellingPageRouteArgs(key: key, params: params));

  static const String name = 'SellingPageRoute';
}

class SellingPageRouteArgs {
  const SellingPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i19.SellLogPage]
class SellLogPageRoute extends _i33.PageRouteInfo<SellLogPageRouteArgs> {
  SellLogPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/sell/log',
            args: SellLogPageRouteArgs(key: key, params: params));

  static const String name = 'SellLogPageRoute';
}

class SellLogPageRouteArgs {
  const SellLogPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i20.WantRecvPage]
class WantRecvPageRoute extends _i33.PageRouteInfo<WantRecvPageRouteArgs> {
  WantRecvPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/want/recv',
            args: WantRecvPageRouteArgs(key: key, params: params));

  static const String name = 'WantRecvPageRoute';
}

class WantRecvPageRouteArgs {
  const WantRecvPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantRecvPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i21.WantingPage]
class WantingPageRoute extends _i33.PageRouteInfo<WantingPageRouteArgs> {
  WantingPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/want/ing',
            args: WantingPageRouteArgs(key: key, params: params));

  static const String name = 'WantingPageRoute';
}

class WantingPageRouteArgs {
  const WantingPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i22.WantLaunchPage]
class WantLaunchPageRoute extends _i33.PageRouteInfo<WantLaunchPageRouteArgs> {
  WantLaunchPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/want/launch',
            args: WantLaunchPageRouteArgs(key: key, params: params));

  static const String name = 'WantLaunchPageRoute';
}

class WantLaunchPageRouteArgs {
  const WantLaunchPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLaunchPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i23.WantLogPage]
class WantLogPageRoute extends _i33.PageRouteInfo<WantLogPageRouteArgs> {
  WantLogPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/my/want/log',
            args: WantLogPageRouteArgs(key: key, params: params));

  static const String name = 'WantLogPageRoute';
}

class WantLogPageRouteArgs {
  const WantLogPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WantLogPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i24.IdentificationPage]
class IdentificationPageRoute
    extends _i33.PageRouteInfo<IdentificationPageRouteArgs> {
  IdentificationPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/identification',
            args: IdentificationPageRouteArgs(key: key, params: params));

  static const String name = 'IdentificationPageRoute';
}

class IdentificationPageRouteArgs {
  const IdentificationPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'IdentificationPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i25.SteamSettingPage]
class SteamSettingPageRoute
    extends _i33.PageRouteInfo<SteamSettingPageRouteArgs> {
  SteamSettingPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/steam',
            args: SteamSettingPageRouteArgs(key: key, params: params));

  static const String name = 'SteamSettingPageRoute';
}

class SteamSettingPageRouteArgs {
  const SteamSettingPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SteamSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i26.TradeURLPage]
class TradeURLPageRoute extends _i33.PageRouteInfo<TradeURLPageRouteArgs> {
  TradeURLPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/steam/url',
            args: TradeURLPageRouteArgs(key: key, params: params));

  static const String name = 'TradeURLPageRoute';
}

class TradeURLPageRouteArgs {
  const TradeURLPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'TradeURLPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i27.ApiKeyPage]
class ApiKeyPageRoute extends _i33.PageRouteInfo<ApiKeyPageRouteArgs> {
  ApiKeyPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/steam/api',
            args: ApiKeyPageRouteArgs(key: key, params: params));

  static const String name = 'ApiKeyPageRoute';
}

class ApiKeyPageRouteArgs {
  const ApiKeyPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'ApiKeyPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i28.SystemSettingPage]
class SystemSettingPageRoute
    extends _i33.PageRouteInfo<SystemSettingPageRouteArgs> {
  SystemSettingPageRoute({_i36.Key? key})
      : super(name,
            path: '/my/settings', args: SystemSettingPageRouteArgs(key: key));

  static const String name = 'SystemSettingPageRoute';
}

class SystemSettingPageRouteArgs {
  const SystemSettingPageRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'SystemSettingPageRouteArgs{key: $key}';
  }
}

/// generated route for [_i29.MsgSettingPage]
class MsgSettingPageRoute extends _i33.PageRouteInfo<MsgSettingPageRouteArgs> {
  MsgSettingPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/msg',
            args: MsgSettingPageRouteArgs(key: key, params: params));

  static const String name = 'MsgSettingPageRoute';
}

class MsgSettingPageRouteArgs {
  const MsgSettingPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'MsgSettingPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i30.SafePage]
class SafePageRoute extends _i33.PageRouteInfo<SafePageRouteArgs> {
  SafePageRoute({_i36.Key? key})
      : super(name, path: '/settings/safe', args: SafePageRouteArgs(key: key));

  static const String name = 'SafePageRoute';
}

class SafePageRouteArgs {
  const SafePageRouteArgs({this.key});

  final _i36.Key? key;

  @override
  String toString() {
    return 'SafePageRouteArgs{key: $key}';
  }
}

/// generated route for [_i31.WechatPage]
class WechatPageRoute extends _i33.PageRouteInfo<WechatPageRouteArgs> {
  WechatPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/wechat',
            args: WechatPageRouteArgs(key: key, params: params));

  static const String name = 'WechatPageRoute';
}

class WechatPageRouteArgs {
  const WechatPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'WechatPageRouteArgs{key: $key, params: $params}';
  }
}

/// generated route for [_i32.SellerPage]
class SellerPageRoute extends _i33.PageRouteInfo<SellerPageRouteArgs> {
  SellerPageRoute({_i36.Key? key, dynamic params})
      : super(name,
            path: '/settings/seller',
            args: SellerPageRouteArgs(key: key, params: params));

  static const String name = 'SellerPageRoute';
}

class SellerPageRouteArgs {
  const SellerPageRouteArgs({this.key, this.params});

  final _i36.Key? key;

  final dynamic params;

  @override
  String toString() {
    return 'SellerPageRouteArgs{key: $key, params: $params}';
  }
}
