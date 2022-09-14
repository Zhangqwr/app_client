import 'dart:html';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../utils/flutter_log.dart';

class NavigatorUtils {
  /// push一个不会显示的页面
  static Future<T?> pushTransparentPage<T>(
      {required BuildContext context, required Widget page}) {
    return Navigator.push<T>(
      context,
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (_, __, ___) => page,
      ),
    );
  }

  /*
  通过路由名称跳转，不能携带参数
  eg. NavigatorUtils.pushNamed(context, RouteName.collectionPage);
   */
  static Future<T?> pushNamed<T extends Object?>(
      BuildContext context, String path) {
    unfocus();
    return AutoRouter.of(context).pushNamed(path);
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

  static void popRootAndPush(BuildContext context, PageRouteInfo route) {
    AutoRouter.of(context).popUntilRoot();
    AutoRouter.of(context).pushAll([route]);
  }

  /*
  根据页面名称回到某一个已经存在的页面
  name (eg. CollectionPageRoute.name 系统生成的）
  返回值 是否成功返回
   */
  static bool popUntilRouteWithRoute(BuildContext context, String name) {
    bool hadPage = false;
    for (var element in context.router.stack) {
      if (element.name == name) {
        hadPage = true;
        break;
      }
    }
    if (hadPage) {
      unfocus();
      AutoRouter.of(context).popUntilRouteWithName(name);
    } else {
      Log.d('要回退的页面不存在：$name');
    }
    return hadPage;
  }

  /*
  通过路由信息跳转，可以携带参数
  eg. NavigatorUtils.push(context, CollectionPageRoute(collectionType: CollectionType.product));
   */
  static Future<T?> push<T extends Object?>(
      BuildContext context, PageRouteInfo<dynamic> routeInfo) async {
    unfocus();
    if (kIsWeb && routeInfo is BrowserPageRoute) {
      window.open(routeInfo.args!.url!, "_blank");
      return Future.value(null);
    }
    return AutoRouter.of(context).push<T>(routeInfo);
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

  /// 跳转帮助中心
  static void turnToHelpCenter(BuildContext context) {
    final url = Env.envConfig.webBaseUrl + "/help_center";
    NavigatorUtils.push(
      context,
      BrowserPageRoute(
        url: url,
      ),
    );
  }

  /// 打开steam库存设置页
  static void openSteamInventoryPublicTab(BuildContext context) {
    push(
      context,
      BrowserPageRoute(
          url: 'https://steamcommunity.com/profiles/' +
              defaultUserModel.user!.steamId +
              '/edit/settings'),
    );
  }

  /// 再web跳转到app
  static void goApp() {
    if (kIsWeb) {
      launchUrlString(Env.envConfig.webBaseUrl);
    }
  }
}
