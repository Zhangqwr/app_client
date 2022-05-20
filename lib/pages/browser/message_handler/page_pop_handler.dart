import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端关闭页面的处理器
class PageCloseHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  PageCloseHandler({required this.context});

  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    context.router.pop();
    return null;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.target.startsWith("pages/pop");
  }
}
