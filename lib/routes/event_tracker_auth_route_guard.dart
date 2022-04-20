import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';

/// 监听页面跳转的拦截器
class EventTrackerAutoGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final topRoute = router.topRoute;
    final toRoute = resolver.route;

    // 打开页面打点
    EventTrackerCommon.commonPageEnter(topRoute.path, toRoute.path);

    // 跳转
    resolver.next(true);
  }
}
