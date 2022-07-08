import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

extension RouteInfo on BuildContext {
  /// 获取当前路由的呈现者，谁push的当前route
  RouteData? get presenterRoute => router.stackData.length > 1
      ? router.stackData[router.stackData.length - 2]
      : null;
}
