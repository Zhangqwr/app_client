import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/material.dart';

class EventTrackerRouterObserverStore {
  /// root tab path
  String? tabCurrentPath;

  updateTabCurrentPathByRoute(TabPageRoute route) {
    tabCurrentPath = route.path;
  }
}

extension Tracker on Route<dynamic> {
  String trackId() {
    if (settings is MaterialPageX) {
      return (settings as MaterialPageX).routeData.path;
    }
    return settings.name ?? '';
  }
}

/// 获取当前路由对应的path
/// 路由对象
String getCurrentRoutePath(StackRouter? router) {
  final path_target = router?.topRoute.match ?? "";
  return path_target;
  // 有点麻烦，也无法区分页面内的子路由
  // if (router != null) {
  //   if (router.stack.length > 0) {
  //     final current = router.stack.last;
  //     final path = current.routeData.path;
  //     return path;
  //   }
  // }
}

late final EventTrackerRouterObserverStore _observerStore =
    EventTrackerRouterObserverStore();

class EventTrackerRouterObserver extends AutoRouterObserver {
  /// 不要在EventTrackerRouterObserver中存储，
  /// 每次导航EventTrackerRouterObserver的对象会重新生成。
  // String? tabCurrentPath;

  /// 检查是否替换根路径。
  /// 根路径 / 的tabs页面向下push无法传递正确的选中tab
  String? _checkIfRootPath(Route<dynamic>? route, String? name) {
    if (name == RouteName.root &&
        route != null &&
        _observerStore.tabCurrentPath != null) {
      return _observerStore.tabCurrentPath;
    }
    return name;
  }

  /// 对push类型的导航进行打点
  _trackRoute(Route<dynamic> to, {Route<dynamic>? from}) {
    if (from is DialogRoute || to is DialogRoute) {
      return;
    }
    final fromId = _checkIfRootPath(from, from?.trackId());
    final toId = to.trackId();
    // push一个弹窗，此时toId为空，不上报
    if (toId.isNotEmpty) {
      EventTrackerCommon.commonPageEnter(
          from: fromId, to: toId, ext: to.settings.arguments);
    }
  }

  /// 对tab切换类型的导航进行打点
  _trackTabRoute(TabPageRoute to, {TabPageRoute? from}) {
    EventTrackerCommon.commonPageEnter(from: from?.path, to: to.path);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _trackRoute(route, from: previousRoute);
    Log.d(
        "didPush from: ${previousRoute?.settings.name}, to: ${route.settings.name}");
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    Log.d(
        "didPop from: ${previousRoute?.settings.name}, to: ${route.settings.name}");
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _trackRoute(route, from: previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _trackRoute(newRoute!, from: oldRoute);
  }

  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    _observerStore.updateTabCurrentPathByRoute(route);
    _trackTabRoute(route, from: previousRoute);
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    _observerStore.updateTabCurrentPathByRoute(route);
    _trackTabRoute(route, from: previousRoute);
  }
}
