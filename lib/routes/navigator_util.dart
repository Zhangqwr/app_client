import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class NavigatorUtils {
  static void pushNamed(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).pushNamed(path);
  }

  static void replaceNamed(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).replaceNamed(path);
  }

  static void popUntilRouteWithName(BuildContext context, String path) {
    unfocus();
    AutoRouter.of(context).popUntilRouteWithName(path);
  }

  static void push(BuildContext context, PageRouteInfo<dynamic> routeInfo) {
    unfocus();
    AutoRouter.of(context).push(routeInfo);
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
}
