import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端打开Flutter一个页面的处理器.
/// 注意：目前仅支持固定路径的页面。若目标页面需要携带参数，则需要单独适配。
class PagePushHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  PagePushHandler({required this.context});

  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    /// http(s) 直接进入webview
    if (message.originMessage.message.startsWith('http')) {
      context.router.push(BrowserPageRoute(
        url: message.originMessage.message,
        useDocumentTitle: true,
        useNavigationBar: true,
      ));
      return BridgeJavascriptMessageHandler.defaultSuccessResult;
    }
    final params = message.params;
    if (params == null) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }

    if (params is Map<String, dynamic>) {
      final path = params["path"] as String?;
      if (path == null) {
        return BridgeJavascriptMessageHandler.defaultFailResult;
      }

      try {
        context.router.pushNamed(path);
        return BridgeJavascriptMessageHandler.defaultSuccessResult;
      } catch (e) {
        return BridgeJavascriptMessageHandler.defaultFailResult;
      }
    }

    return BridgeJavascriptMessageHandler.defaultFailResult;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.originMessage.message.startsWith('http') ||
        (message.channel == "pages" && message.action == "push");
  }
}
