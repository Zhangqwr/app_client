import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart';

/// 更改浏览器标题
class DocumentTitleModifier extends AutoRouterObserver {
  _setTitleUsingMeta(Map<String, dynamic> meta) {
    /// TODO: 获取route标题
    String? title;
    title ??= "CS2GO";
    SystemChrome.setApplicationSwitcherDescription(
      ApplicationSwitcherDescription(
        label: title,
        primaryColor: 0xffaaaaaa, // Color is required
      ),
    );
  }

  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    _setTitleUsingMeta(route.routeInfo.meta);
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    _setTitleUsingMeta(route.routeInfo.meta);
  }
}
