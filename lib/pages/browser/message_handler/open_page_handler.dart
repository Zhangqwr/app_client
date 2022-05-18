import 'dart:async';

import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端打开Flutter一个页面的处理器
class OpenPageHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  OpenPageHandler({required this.context});

  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    final params = message.params ?? {};
    final path = params["path"];
    if (path == null || path is! String) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }

    try {
      NavigatorUtils.pushNamed(context, path);
      return BridgeJavascriptMessageHandler.defaultSuccessResult;
    } catch (e) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }
  }

  @override
  String get identifier => "openPage";
}
