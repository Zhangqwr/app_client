import 'dart:async';

import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端切换tab。
/// 注意，会将现有页面都pop出去
class PageTabHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  PageTabHandler({required this.context});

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
    return message.channel == "pages" && message.action == "tab";
  }
}
