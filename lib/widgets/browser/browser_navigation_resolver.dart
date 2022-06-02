import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// webview导航加载决策
abstract class BrowserNavigationResolver {
  /// 观察者，通过该属性向外发送信息
  BrowserNavigationResolverListener? listener;

  /// 对一个导航进行决策
  FutureOr<NavigationDecision> resolve(NavigationRequest request,
      WebViewController controller, BuildContext context) {
    listener?.beforeNavigateRequest(this, request);
    return NavigationDecision.navigate;
  }
}

/// webview导航加载决策的观察者
abstract class BrowserNavigationResolverListener {
  /// 决定加载一个请求
  beforeNavigateRequest(
      BrowserNavigationResolver resolver, NavigationRequest request);

  /// 决定拒绝一个请求
  beforePreventRequest(
      BrowserNavigationResolver resolver, NavigationRequest request);
}
