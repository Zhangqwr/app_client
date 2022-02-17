import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class NavigatorUtils {
  /*
  通过路由名称跳转，不能携带参数
  eg. NavigatorUtils.pushNamed(context, RouteName.collectionPage);
   */
  static void pushNamed(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).pushNamed(path);
  }

  static void pushRoute(
      BuildContext context, PageRouteInfo<dynamic> routeInfo) {
    unfocus();
    AutoRouter.of(context).push(routeInfo);
  }

  static void replaceNamed(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).replaceNamed(path);
  }

  static void popUntilRouteWithName(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).popUntilRouteWithName(path);
  }

  /*
  通过路由信息跳转，可以携带参数
  eg. NavigatorUtils.push(context, CollectionPageRoute(collectionType: CollectionType.product));
   */
  static Future<T?> push<T extends Object?>(
      BuildContext context, PageRouteInfo<dynamic> routeInfo) async {
    unfocus();
    return AutoRouter.of(context).push(routeInfo);
  }

  /// 返回
  static void goBack(BuildContext context) {
    unfocus();
    AutoRouter.of(context).pop();
  }

  /// 带参数返回
  static void goBackWitharguments(BuildContext context, Object result) {
    unfocus();
    Navigator.pop<Object>(context, result);
  }

  static void unfocus() {
    // 使用下面的方式，会触发不必要的build。
    // FocusScope.of(context).unfocus();
    // https://github.com/flutter/flutter/issues/47128#issuecomment-627551073
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static void removeLast(BuildContext context) {
    unfocus();
    AutoRouter.of(context).removeLast();
  }

  static void replaceRoute(
      BuildContext context, PageRouteInfo<dynamic> routeInfo) {
    unfocus();
    AutoRouter.of(context).replace(routeInfo);
  }
}
