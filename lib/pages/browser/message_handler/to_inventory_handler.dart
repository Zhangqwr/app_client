import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端跳转库存页面的处理器
class PageTurnToInventoryHandler implements BridgeJavascriptMessageHandler {
  final BuildContext context;

  PageTurnToInventoryHandler({required this.context});

  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    // 先回到首页
    context.router.popUntilRoot();
    // 同时发出切换子路由的通知
    eventBusUtil.emit(TabBarSelectChangeEvent(RouteName.inventoryTab));
    return null;
  }

  @override
  String get identifier => "toInventoryPage";
}
