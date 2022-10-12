import 'dart:async';
import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// 拦截Store登录回调的链接
class SteamCookieUpdateResolver implements BrowserNavigationResolver {
  final VoidCallback? resolverStoreUrlSuc;

  SteamCookieUpdateResolver({this.resolverStoreUrlSuc});

  @override
  FutureOr<NavigationDecision> resolve(NavigationRequest request,
      WebViewController controller, BuildContext context) async {
    // 如果有Store的登录跳转，先做拦截处理
    if (request.url.contains('store.steampowered.com/account')) {
      if (resolverStoreUrlSuc != null) {
        resolverStoreUrlSuc!();
      }

      return NavigationDecision.prevent;
    }
    return NavigationDecision.navigate;
  }
}
