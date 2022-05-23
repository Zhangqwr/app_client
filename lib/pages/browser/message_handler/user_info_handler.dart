import 'dart:async';

import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/webview_javascript_bridge/webview_javascript_bridge.dart';
import 'package:openapi/openapi.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// JS端关闭页面的处理器
class UserInfoHandler implements BridgeJavascriptMessageHandler {
  @override
  FutureOr<dynamic>? handleMessage(
      BridgeMessage message, WebViewController controller) {
    return standardSerializers.serialize(defaultUserModel.user);
  }

  @override
  FutureOr<bool> canHandleMessage(
      BridgeMessage message, WebViewController controller) {
    return message.action.contains('getUserInfo');
  }
}
