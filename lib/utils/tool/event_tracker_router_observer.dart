import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/cupertino.dart';

class EventTrackerRouterObserver extends AutoRouterObserver {
  _trackRoute({Route<dynamic>? from, required Route<dynamic> to}) {
    EventTrackerCommon.commonPageEnter(
        from?.settings.name ?? '', to.settings.name ?? '');
  }

  _trackTabRoute(TabPageRoute to, {TabPageRoute? from}) {
    EventTrackerCommon.commonPageEnter(from?.name ?? '', to.name);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _trackRoute(to: route, from: previousRoute);
  }

  /// The [Navigator] removed `route`.
  ///
  /// If only one route is being removed, then the route immediately below
  /// that one, if any, is `previousRoute`.
  ///
  /// If multiple routes are being removed, then the route below the
  /// bottommost route being removed, if any, is `previousRoute`, and this
  /// method will be called once for each removed route, from the topmost route
  /// to the bottommost route.
  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _trackRoute(to: route, from: previousRoute);
  }

  /// The [Navigator] replaced `oldRoute` with `newRoute`.
  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _trackRoute(to: newRoute!, from: oldRoute);
  }

  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    _trackTabRoute(route, from: previousRoute);
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    _trackTabRoute(route, from: previousRoute);
  }
}
