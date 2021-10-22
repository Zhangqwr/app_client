// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i11;
import 'package:flutter/material.dart' as _i12;

import '../pages/AppMain/account/about.dart' as _i5;
import '../pages/AppMain/account/account.dart' as _i6;
import '../pages/AppMain/account/info.dart' as _i7;
import '../pages/AppMain/account/system_setting.dart' as _i9;
import '../pages/AppMain/account/trade_setting.dart' as _i10;
import '../pages/AppMain/account/trade_url.dart' as _i8;
import '../pages/AppMain/AppMain.dart' as _i1;
import '../pages/Login/Login.dart' as _i3;
import '../pages/SplashPage/SplashPage.dart' as _i4;
import '../widgets/webview_page.dart' as _i2;
import 'routers.dart' as _i13;

class AppRouter extends _i11.RootStackRouter {
  AppRouter(
      {_i12.GlobalKey<_i12.NavigatorState>? navigatorKey,
      required this.authGuard})
      : super(navigatorKey);

  final _i13.AuthGuard authGuard;

  @override
  final Map<String, _i11.PageFactory> pagesMap = {
    AppMainRoute.name: (routeData) {
      final args = routeData.argsAs<AppMainRouteArgs>(
          orElse: () => const AppMainRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i1.AppMain(key: args.key, params: args.params));
    },
    WebViewPageRoute.name: (routeData) {
      final queryParams = routeData.queryParams;
      final args = routeData.argsAs<WebViewPageRouteArgs>(
          orElse: () => WebViewPageRouteArgs(
              title: queryParams.optString('title'),
              url: queryParams.optString('url')));
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i2.WebViewPage(args.title, args.url, key: args.key));
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>(
          orElse: () => const LoginRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData,
          child: _i3.Login(key: args.key, params: args.params));
    },
    SplashPageRoute.name: (routeData) {
      final args = routeData.argsAs<SplashPageRouteArgs>(
          orElse: () => const SplashPageRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i4.SplashPage(key: args.key));
    },
    AboutPageRoute.name: (routeData) {
      final args = routeData.argsAs<AboutPageRouteArgs>(
          orElse: () => const AboutPageRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.AboutPage(key: args.key));
    },
    AccountPageRoute.name: (routeData) {
      final args = routeData.argsAs<AccountPageRouteArgs>(
          orElse: () => const AccountPageRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i6.AccountPage(key: args.key));
    },
    AccountInfoRoute.name: (routeData) {
      final args = routeData.argsAs<AccountInfoRouteArgs>(
          orElse: () => const AccountInfoRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i7.AccountInfo(key: args.key));
    },
    TradeUrlRoute.name: (routeData) {
      final args = routeData.argsAs<TradeUrlRouteArgs>(
          orElse: () => const TradeUrlRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i8.TradeUrl(key: args.key));
    },
    SystemSettingRoute.name: (routeData) {
      final args = routeData.argsAs<SystemSettingRouteArgs>(
          orElse: () => const SystemSettingRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i9.SystemSetting(key: args.key));
    },
    TradeSettingRoute.name: (routeData) {
      final args = routeData.argsAs<TradeSettingRouteArgs>(
          orElse: () => const TradeSettingRouteArgs());
      return _i11.MaterialPageX<dynamic>(
          routeData: routeData, child: _i10.TradeSetting(key: args.key));
    }
  };

  @override
  List<_i11.RouteConfig> get routes => [
        _i11.RouteConfig('/#redirect',
            path: '/', redirectTo: '/appMain', fullMatch: true),
        _i11.RouteConfig(AppMainRoute.name, path: '/appMain'),
        _i11.RouteConfig(WebViewPageRoute.name, path: '/webView'),
        _i11.RouteConfig(LoginRoute.name, path: '/login'),
        _i11.RouteConfig(SplashPageRoute.name, path: '/splashPage'),
        _i11.RouteConfig(AboutPageRoute.name, path: '/myself/settings/about'),
        _i11.RouteConfig(AccountPageRoute.name,
            path: '/myself', guards: [authGuard]),
        _i11.RouteConfig(AccountInfoRoute.name,
            path: '/myself/settings/info', guards: [authGuard]),
        _i11.RouteConfig(TradeUrlRoute.name,
            path: '/myself/settings/trade/url', guards: [authGuard]),
        _i11.RouteConfig(SystemSettingRoute.name,
            path: '/myself/settings', guards: [authGuard]),
        _i11.RouteConfig(TradeSettingRoute.name,
            path: '/myself/settings/trade', guards: [authGuard])
      ];
}

/// generated route for [_i1.AppMain]
class AppMainRoute extends _i11.PageRouteInfo<AppMainRouteArgs> {
  AppMainRoute({_i12.Key? key, dynamic params})
      : super(name,
            path: '/appMain', args: AppMainRouteArgs(key: key, params: params));

  static const String name = 'AppMainRoute';
}

class AppMainRouteArgs {
  const AppMainRouteArgs({this.key, this.params});

  final _i12.Key? key;

  final dynamic params;
}

/// generated route for [_i2.WebViewPage]
class WebViewPageRoute extends _i11.PageRouteInfo<WebViewPageRouteArgs> {
  WebViewPageRoute(
      {required String? title, required String? url, _i12.Key? key})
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

  final _i12.Key? key;
}

/// generated route for [_i3.Login]
class LoginRoute extends _i11.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({_i12.Key? key, dynamic params})
      : super(name,
            path: '/login', args: LoginRouteArgs(key: key, params: params));

  static const String name = 'LoginRoute';
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.params});

  final _i12.Key? key;

  final dynamic params;
}

/// generated route for [_i4.SplashPage]
class SplashPageRoute extends _i11.PageRouteInfo<SplashPageRouteArgs> {
  SplashPageRoute({_i12.Key? key})
      : super(name, path: '/splashPage', args: SplashPageRouteArgs(key: key));

  static const String name = 'SplashPageRoute';
}

class SplashPageRouteArgs {
  const SplashPageRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i5.AboutPage]
class AboutPageRoute extends _i11.PageRouteInfo<AboutPageRouteArgs> {
  AboutPageRoute({_i12.Key? key})
      : super(name,
            path: '/myself/settings/about', args: AboutPageRouteArgs(key: key));

  static const String name = 'AboutPageRoute';
}

class AboutPageRouteArgs {
  const AboutPageRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i6.AccountPage]
class AccountPageRoute extends _i11.PageRouteInfo<AccountPageRouteArgs> {
  AccountPageRoute({_i12.Key? key})
      : super(name, path: '/myself', args: AccountPageRouteArgs(key: key));

  static const String name = 'AccountPageRoute';
}

class AccountPageRouteArgs {
  const AccountPageRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i7.AccountInfo]
class AccountInfoRoute extends _i11.PageRouteInfo<AccountInfoRouteArgs> {
  AccountInfoRoute({_i12.Key? key})
      : super(name,
            path: '/myself/settings/info',
            args: AccountInfoRouteArgs(key: key));

  static const String name = 'AccountInfoRoute';
}

class AccountInfoRouteArgs {
  const AccountInfoRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i8.TradeUrl]
class TradeUrlRoute extends _i11.PageRouteInfo<TradeUrlRouteArgs> {
  TradeUrlRoute({_i12.Key? key})
      : super(name,
            path: '/myself/settings/trade/url',
            args: TradeUrlRouteArgs(key: key));

  static const String name = 'TradeUrlRoute';
}

class TradeUrlRouteArgs {
  const TradeUrlRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i9.SystemSetting]
class SystemSettingRoute extends _i11.PageRouteInfo<SystemSettingRouteArgs> {
  SystemSettingRoute({_i12.Key? key})
      : super(name,
            path: '/myself/settings', args: SystemSettingRouteArgs(key: key));

  static const String name = 'SystemSettingRoute';
}

class SystemSettingRouteArgs {
  const SystemSettingRouteArgs({this.key});

  final _i12.Key? key;
}

/// generated route for [_i10.TradeSetting]
class TradeSettingRoute extends _i11.PageRouteInfo<TradeSettingRouteArgs> {
  TradeSettingRoute({_i12.Key? key})
      : super(name,
            path: '/myself/settings/trade',
            args: TradeSettingRouteArgs(key: key));

  static const String name = 'TradeSettingRoute';
}

class TradeSettingRouteArgs {
  const TradeSettingRouteArgs({this.key});

  final _i12.Key? key;
}
