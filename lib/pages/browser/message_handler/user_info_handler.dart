import 'dart:async';

import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端关闭页面的处理器
class UserInfoHandler implements BridgeJavascriptMessageHandler {
  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    final user = UserModel.userOriginalMsg();
    if (user == null || (user is String && user.isEmpty)) {
      return null;
    }

    return {"data": user};
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.target.startsWith('default/getUserInfo');
  }
}
