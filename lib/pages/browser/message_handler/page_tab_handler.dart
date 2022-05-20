import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端切换tab。
/// 注意，会将现有页面都pop出去
class PageTabHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  PageTabHandler({required this.context});

  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    final params = message.params ?? {};
    final tab = params["tab"] as String?;
    if (tab == null) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }

    try {
      context.router.popUntilRoot();
      // 同时发出切换子路由的通知
      eventBusUtil.emit(TabBarSelectChangeEvent(tab));
      return BridgeJavascriptMessageHandler.defaultSuccessResult;
    } catch (e) {
      return BridgeJavascriptMessageHandler.defaultFailResult;
    }
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.target.startsWith('pages/tab');
  }
}
