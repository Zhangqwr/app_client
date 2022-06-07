import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// webview导航加载决策
abstract class BrowserNavigationResolver {
  /// 对一个导航进行决策
  FutureOr<NavigationDecision> resolve(NavigationRequest request,
      WebViewController controller, BuildContext context) {
    return NavigationDecision.navigate;
  }
}
