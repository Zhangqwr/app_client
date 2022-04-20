import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:openapi/openapi.dart';

/// 监听页面是否需要登录的拦截器
class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (UserModel.isLogin()) {
      resolver.next(true);
      return;
    }
    // 需要登陆的路由，但没有登陆信息。需要记录当前页面路由，在登陆成功后恢复，并切换到目标
    final rootRouter = router.root;
    final topRoute = router.topRoute;
    final loginRoute = LoginRoute(onResult: ({Account? user}) {
      if (user != null) {
        rootRouter.popUntilRouteWithName(topRoute.name);
        Future.delayed(const Duration(milliseconds: 2), () {
          resolver.next(true);
        });
      }
    });
    rootRouter.push(loginRoute);
  }
}
