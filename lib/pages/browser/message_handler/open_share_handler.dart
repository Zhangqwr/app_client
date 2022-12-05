import 'dart:async';

import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/routes/routes_browser.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/share/share_platform_picker.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端打开Flutter分享页面的处理器
class OpenShareHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  OpenShareHandler({required this.context});

  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    final params = message.params;
    if (params == null) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }
    if (params is Map<String, dynamic>) {
      final url = params["share_url"];
      final title = params["title"];
      // final desc = params["desc"];
      // final image = params["img_url"];
      if (url == null || url is! String || title == null || title is! String) {
        return BridgeJavascriptMessageHandler.defaultFailResult;
      }

      // toastInfo("TODO:网页分享" + url);
      // toastInfo("TODO:网页分享1" + title);

      final content = ShareContent(
          title: title, url: url, current: BrowserRouteNames.browser);
      SharePlatformPicker(content: content).present(context);
    }
    return BridgeJavascriptMessageHandler.defaultFailResult;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.action.contains('openSharePage');
  }
}
