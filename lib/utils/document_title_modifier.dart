import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart';

/// 更改浏览器标题
class DocumentTitleModifier extends AutoRouterObserver {
  _setTitle(dynamic title) {
    SystemChrome.setApplicationSwitcherDescription(
      ApplicationSwitcherDescription(
        label: (title ?? "CS2GO") as String,
        primaryColor: 0xffaaaaaa, // Color is required
      ),
    );
  }

  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    _setTitle(route.routeInfo.meta["title"]);
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    _setTitle(route.routeInfo.meta["title"]);
  }
}
