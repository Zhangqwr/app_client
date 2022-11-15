import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/deeplink/deeplink_stream.dart';
import 'package:cs2go_app/deeplink/path_map.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/utils/apps_flyer_event.dart';
import 'package:cs2go_app/utils/tool/event_tracker_deeplink.dart';
import 'package:flutter/cupertino.dart';

mixin DeepLinkHandler<T extends StatefulWidget> on State<T> {
  StreamSubscription<String?>? _streamSubscription;

  @override
  void initState() {
    super.initState();
    _streamSubscription = deepLinkSubject.listen((value) {
      final oneLink = appsFlyerOptions.appInviteOneLink;
      if (value != null && oneLink != null && value.contains(oneLink)) {
        return;
      }
      _handleDeepLink(value);
    });
  }

  @override
  void dispose() {
    _streamSubscription?.cancel();
    super.dispose();
  }

  _handleDeepLink(String? link) {
    if (link == null) {
      return;
    }
    EventTrackerDeepLink.receiveDeepLink(link);
    try {
      final uri = Uri.parse(link);

      /// cs2go://xxx格式的
      if (uri.scheme.contains('cs2go')) {
        PageSwitcher(context).switchByStringMessage(link);
        return;
      }

      /// https://xxx.cs2go.com?jumpTo=xxx格式的
      if (uri.hasQuery && uri.queryParameters['jumpTo'] != null) {
        String jumpTo = uri.queryParameters['jumpTo']!;
        jumpTo = Uri.decodeQueryComponent(jumpTo);
        PageSwitcher(context).switchByStringMessage(jumpTo);
        return;
      }

      /// 和路由格式匹配的（过滤空，防止匹配单独域名）
      final components =
          link.split(uri.host).where((element) => element != '').toList();
      if (components.length > 1) {
        /// 防止url的path被编码
        var routePath = Uri.decodeComponent(components[1]);

        /// 过滤 us/th 站点路由
        final exp = new RegExp(r"^/(us|th)/");
        if (routePath.startsWith(exp)) {
          routePath = routePath.replaceFirst(exp, "/");
        }

        /// 特殊匹配路由
        final mapped = PathMap.resolve(routePath);
        if (mapped != null) {
          PageSwitcher(context).switchByStringMessage(mapped);
          return;
        }

        /// 黑名单
        final blackList = ["/"];
        if (blackList.contains(uri.path)) {
          return;
        }
        context.router.pushNamed(routePath,
            onFailure: (NavigationFailure failure) {
          /// push失败，说明没有对应的路由，通过webView加载对应网页
          PageSwitcher(context).switchByStringMessage(uri.toString());
        });
      }
    } catch (e) {}
  }
}
