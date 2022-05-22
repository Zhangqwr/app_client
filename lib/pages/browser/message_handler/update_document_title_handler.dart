import 'dart:async';

import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:webview_flutter/webview_flutter.dart';

typedef UpdateDocumentTitleHandlerCallback = Function(String? title);

/// 动态更新网站标题到app的navigation bar。依赖JS的通知
class UpdateDocumentTitleHandler implements BridgeJavascriptMessageHandler {
  /// 获取到的title
  String? _title;

  UpdateDocumentTitleHandlerCallback callback;

  UpdateDocumentTitleHandler(this.callback);

  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) async {
    String? title = message.params?["title"] as String?;
    title ??= await controller.getTitle();
    if (_title != title) {
      _title = title;
      callback(_title);
    }
    return BridgeJavascriptMessageHandler.defaultSuccessResult;
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.action.contains('updateDocumentTitle');
  }
}
