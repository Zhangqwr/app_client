import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/events/tabbar_select_change_event.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:webview_flutter/platform_interface.dart';

class PageSwitcher {
  final BuildContext context;

  PageSwitcher(this.context);

  bool switchByStringMessage(String message) {
    try {
      const decoder = JSONUriDecoder();
      final obj = decoder.decode(JavascriptMessage(message));
      return switchByMessage(obj);
    } catch (e) {
      /// http(s) 直接进入webview
      if (message.startsWith('http')) {
        context.router.push(BrowserPageRoute(
          url: message,
          useDocumentTitle: true,
          useNavigationBar: true,
        ));
        return true;
      }
      rethrow;
    }
  }

  bool switchByMessage(BridgeMessage message) {
    if (message.channel == "pages") {
      /// push 页面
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
    } else if (message.channel == "redirect") {
      final params = message.params;
      if (params == null || !(message.params is Map<String, dynamic>)) {
        return false;
      }
      final url = params["url"] as String?;
      if (url == null) {
        return false;
      }
      Map<String, LaunchMode> mapper = {
        "embed": LaunchMode.inAppWebView,
        "window": LaunchMode.externalApplication,
        "system": LaunchMode.platformDefault,
      };
      LaunchMode model = mapper[message.action] ?? LaunchMode.platformDefault;
      launchUrlString(url, mode: model);
    }
    return false;
  }
}
