import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:webview_flutter/platform_interface.dart';

class PageSwitcher {
  final BuildContext context;

  PageSwitcher(this.context);

  bool switchByStringMessage(String message) {
    /// http(s) 直接进入webview
    if (message.startsWith('http')) {
      context.router.push(BrowserPageRoute(
        url: message,
        useDocumentTitle: true,
        useNavigationBar: true,
      ));
      return true;
    }
    const decoder = JSONUriDecoder();
    final obj = decoder.decode(JavascriptMessage(message));
    return switchByMessage(obj);
  }

  bool switchByMessage(BridgeMessage message) {
    /// http(s) 直接进入webview
    if (message.originMessage.message.startsWith('http')) {
      context.router.push(BrowserPageRoute(
        url: message.originMessage.message,
        useDocumentTitle: true,
        useNavigationBar: true,
      ));
      return true;
    }

    /// push 页面
    if (message.channel == "pages") {
      final params = message.params;
      if (message.action == "push") {
        if (params == null) {
          return false;
        }

        if (params is Map<String, dynamic>) {
          final path = params["path"] as String?;
          if (path == null) {
            return false;
          }

          try {
            context.router.pushNamed(path);
            return true;
          } catch (e) {
            return false;
          }
        }
      } else if (message.action == "tab") {
        final tab = params["tab"] as String?;
        if (tab == null) {
          return false;
        }

        try {
          context.router.popUntilRoot();
          // 同时发出切换子路由的通知
          eventBusUtil.emit(TabBarSelectChangeEvent(tab));
          return true;
        } catch (e) {
          return false;
        }
      }
    }
    return false;
  }
}
