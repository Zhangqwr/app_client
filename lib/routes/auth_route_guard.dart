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

    final rootRouter = router.root;
    final loginRoute = LoginRoute(
      onResult: ({Account? user}) {
        resolver.next(user != null);
      },
    );
    rootRouter.push(loginRoute);
  }
}
