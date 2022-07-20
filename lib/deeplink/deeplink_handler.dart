import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/deeplink/deeplink_stream.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:flutter/cupertino.dart';

mixin DeepLinkHandler<T extends StatefulWidget> on State<T> {
  StreamSubscription<String?>? _streamSubscription;
  @override
  void initState() {
    super.initState();
    _streamSubscription = deepLinkSubject.listen((value) {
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
    try {
      final uri = Uri.parse(link);

      /// 和路由格式匹配的
      final components = link.split(uri.host);
      if (components.length > 1) {
        final routePath = components[1];

        /// 黑名单
        final blackList = ["/"];
        if (blackList.contains(uri.path)) {
          return;
        }
        try {
          context.router.pushNamed(routePath);
        } catch (_) {
          _handleDeepLinkByUri(uri);
        }
        return;
      }
      _handleDeepLinkByUri(uri);
    } catch (e) {}
  }

  _handleDeepLinkByUri(Uri uri) {
    /// cs2go://xxx格式的
    if (uri.scheme.contains('cs2go')) {
      PageSwitcher(context).switchByStringMessage(uri.toString());
      return;
    }

    /// https://www.cs2go.com?jumpTo=xxx格式的
    if (uri.hasQuery) {
      String? jumpTo = uri.queryParameters['jumpTo'];
      if (jumpTo == null) {
        return;
      }
      jumpTo = Uri.decodeQueryComponent(jumpTo);
      PageSwitcher(context).switchByStringMessage(jumpTo);
    }
  }
}
