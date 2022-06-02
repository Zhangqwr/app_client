import 'dart:async';

import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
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
    final handled = PageSwitcher(context).switchByMessage(message);
    return handled
        ? BridgeJavascriptMessageHandler.defaultSuccessResult
        : BridgeJavascriptMessageHandler.defaultFailResult;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.originMessage.message.startsWith('http') ||
        (message.channel == "pages" && message.action == "push");
  }
}
