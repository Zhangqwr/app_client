import 'dart:async';

import 'package:cs2go_app/widgets/browser/browser_navigation_resolver.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef BrowserClosureNavigationResolve = FutureOr<NavigationDecision> Function(
    NavigationRequest request,
    WebViewController controller,
    BuildContext context);

class BrowserClosureNavigationResolver implements BrowserNavigationResolver {
  @override
  BrowserNavigationResolverListener? listener;

  final BrowserClosureNavigationResolve resolver;

  BrowserClosureNavigationResolver({required this.resolver});

  @override
  FutureOr<NavigationDecision> resolve(NavigationRequest request,
      WebViewController controller, BuildContext context) {
    return resolver(request, controller, context);
  }
}
