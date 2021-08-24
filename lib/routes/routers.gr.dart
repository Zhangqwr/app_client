// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i1;
import 'package:flutter/material.dart' as _i2;

import '../pages/AppMain/AppMain.dart' as _i4;
import '../pages/AppMain/account/about.dart' as _i9;
import '../pages/AppMain/account/account.dart' as _i10;
import '../pages/AppMain/account/info.dart' as _i12;
import '../pages/AppMain/account/system_setting.dart' as _i14;
import '../pages/AppMain/account/trade_setting.dart' as _i15;
import '../pages/AppMain/account/trade_url.dart' as _i13;
import '../pages/AppMain/trade_offer/trade_offer_detail.dart' as _i11;
import '../pages/Login/AuthToken.dart' as _i7;
import '../pages/Login/Login.dart' as _i6;
import '../pages/SplashPage/SplashPage.dart' as _i8;
import '../widgets/webview_page.dart' as _i5;
import 'routers.dart' as _i3;

class AppRouter extends _i1.RootStackRouter {
  AppRouter(
      {_i2.GlobalKey<_i2.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i3.AuthGuard authGuard;

  @override
  final Map<String, _i1.PageFactory> pagesMap = {
    AppMainRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<AppMainRouteArgs>(
              orElse: () => const AppMainRouteArgs());
          return _i4.AppMain(key: args.key, params: args.params);
        }),
    WebViewPageRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final queryParams = data.queryParams;
          final args = data.argsAs<WebViewPageRouteArgs>(
              orElse: () => WebViewPageRouteArgs(
                  title: queryParams.optString('title'),
                  url: queryParams.optString('url')));
          return _i5.WebViewPage(args.title, args.url, key: args.key);
        }),
    LoginRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args =
              data.argsAs<LoginRouteArgs>(orElse: () => const LoginRouteArgs());
          return _i6.Login(key: args.key, params: args.params);
        }),
    AuthTokenRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<AuthTokenRouteArgs>(
              orElse: () => const AuthTokenRouteArgs());
          return _i7.AuthToken(key: args.key, params: args.params);
        }),
    SplashPageRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<SplashPageRouteArgs>(
              orElse: () => const SplashPageRouteArgs());
          return _i8.SplashPage(key: args.key);
        }),
    AboutPageRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<AboutPageRouteArgs>(
              orElse: () => const AboutPageRouteArgs());
          return _i9.AboutPage(key: args.key);
        }),
    AccountPageRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<AccountPageRouteArgs>(
              orElse: () => const AccountPageRouteArgs());
          return _i10.AccountPage(key: args.key);
        }),
    TradeOfferDetailRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<TradeOfferDetailRouteArgs>(
              orElse: () => const TradeOfferDetailRouteArgs());
          return _i11.TradeOfferDetail(key: args.key, offerId: args.offerId);
        }),
    AccountInfoRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<AccountInfoRouteArgs>(
              orElse: () => const AccountInfoRouteArgs());
          return _i12.AccountInfo(key: args.key);
        }),
    TradeUrlRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<TradeUrlRouteArgs>(
              orElse: () => const TradeUrlRouteArgs());
          return _i13.TradeUrl(key: args.key);
        }),
    SystemSettingRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<SystemSettingRouteArgs>(
              orElse: () => const SystemSettingRouteArgs());
          return _i14.SystemSetting(key: args.key);
        }),
    TradeSettingRoute.name: (routeData) => _i1.MaterialPageX<dynamic>(
        routeData: routeData,
        builder: (data) {
          final args = data.argsAs<TradeSettingRouteArgs>(
              orElse: () => const TradeSettingRouteArgs());
          return _i15.TradeSetting(key: args.key);
        })
  };

  @override
  List<_i1.RouteConfig> get routes => [
        _i1.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i1.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i1.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i1.RouteConfig(LoginRoute.name, path: '/login'),
        _i1.RouteConfig(AuthTokenRoute.name, path: '/authToken'),
        _i1.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i1.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i1.RouteConfig(AccountPageRoute.name,
            path: '/myself', guards: [authGuard]),
        _i1.RouteConfig(TradeOfferDetailRoute.name,
            path: '/tradeOffer', guards: [authGuard]),
        _i1.RouteConfig(AccountInfoRoute.name,
            path: '/myself/settings/info', guards: [authGuard]),
        _i1.RouteConfig(TradeUrlRoute.name,
            path: '/myself/settings/trade/url', guards: [authGuard]),
        _i1.RouteConfig(SystemSettingRoute.name,
            path: '/myself/settings', guards: [authGuard]),
        _i1.RouteConfig(TradeSettingRoute.name,
            path: '/myself/settings/trade', guards: [authGuard])
      ];
}

class AppMainRoute extends _i1.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i2.Key? key, dynamic params})
      : super(name,
            path: '/appMain', args: AppMainRouteArgs(key: key, params: params));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.params});

  final _i2.Key? key;

  final dynamic params;
}

class WebViewPageRoute extends _i1.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute({required String? title, required String? url, _i2.Key? key})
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

  final _i2.Key? key;
}

class LoginRoute extends _i1.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i2.Key? key, dynamic params})
      : super(name,
            path: '/login', args: LoginRouteArgs(key: key, params: params));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.params});

  final _i2.Key? key;

  final dynamic params;
}

class AuthTokenRoute extends _i1.PageRouteInfo<AuthTokenRouteArgs> {
  AuthTokenRoute({_i2.Key? key, dynamic params})
      : super(name,
            path: '/authToken',
            args: AuthTokenRouteArgs(key: key, params: params));

  static const String name = 'AuthTokenRoute';
}

class AuthTokenRouteArgs {
  const AuthTokenRouteArgs({this.key, this.params});

  final _i2.Key? key;

  final dynamic params;
}

class SplashPageRoute extends _i1.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({_i2.Key? key})
      : super(name, path: '/splashPage', args: SplashPageRouteArgs(key: key));

  static const String name = 'SplashPageRoute';
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({this.key});

  final _i2.Key? key;
}

class AboutPageRoute extends _i1.PageRouteInfo<AboutPageRouteArgs> {
  AboutPageRoute({_i2.Key? key})
      : super(name,
            path: '/myself/settings/about', args: AboutPageRouteArgs(key: key));

  static const String name = 'AboutPageRoute';
}

class AboutPageRouteArgs {
  const AboutPageRouteArgs({this.key});

  final _i2.Key? key;
}

class AccountPageRoute extends _i1.PageRouteInfo<AccountPageRouteArgs> {
  AccountPageRoute({_i2.Key? key})
      : super(name, path: '/myself', args: AccountPageRouteArgs(key: key));

  static const String name = 'AccountPageRoute';
}

class AccountPageRouteArgs {
  const AccountPageRouteArgs({this.key});

  final _i2.Key? key;
}

class TradeOfferDetailRoute
    extends _i1.PageRouteInfo<TradeOfferDetailRouteArgs> {
  TradeOfferDetailRoute({_i2.Key? key, String? offerId})
      : super(name,
            path: '/tradeOffer',
            args: TradeOfferDetailRouteArgs(key: key, offerId: offerId));

  static const String name = 'TradeOfferDetailRoute';
}

class TradeOfferDetailRouteArgs {
  const TradeOfferDetailRouteArgs({this.key, this.offerId});

  final _i2.Key? key;

  final String? offerId;
}

class AccountInfoRoute extends _i1.PageRouteInfo<AccountInfoRouteArgs> {
  AccountInfoRoute({_i2.Key? key})
      : super(name,
            path: '/myself/settings/info',
            args: AccountInfoRouteArgs(key: key));

  static const String name = 'AccountInfoRoute';
}

class AccountInfoRouteArgs {
  const AccountInfoRouteArgs({this.key});

  final _i2.Key? key;
}

class TradeUrlRoute extends _i1.PageRouteInfo<TradeUrlRouteArgs> {
  TradeUrlRoute({_i2.Key? key})
      : super(name,
            path: '/myself/settings/trade/url',
            args: TradeUrlRouteArgs(key: key));

  static const String name = 'TradeUrlRoute';
}

class TradeUrlRouteArgs {
  const TradeUrlRouteArgs({this.key});

  final _i2.Key? key;
}

class SystemSettingRoute extends _i1.PageRouteInfo<SystemSettingRouteArgs> {
  SystemSettingRoute({_i2.Key? key})
      : super(name,
            path: '/myself/settings', args: SystemSettingRouteArgs(key: key));

  static const String name = 'SystemSettingRoute';
}

class SystemSettingRouteArgs {
  const SystemSettingRouteArgs({this.key});

  final _i2.Key? key;
}

class TradeSettingRoute extends _i1.PageRouteInfo<TradeSettingRouteArgs> {
  TradeSettingRoute({_i2.Key? key})
      : super(name,
            path: '/myself/settings/trade',
            args: TradeSettingRouteArgs(key: key));

  static const String name = 'TradeSettingRoute';
}

class TradeSettingRouteArgs {
  const TradeSettingRouteArgs({this.key});

  final _i2.Key? key;
}
