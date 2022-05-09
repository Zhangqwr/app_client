import 'dart:async';

import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/webview_bridge/bridge_message.dart';
import 'package:cs2go_app/packages/webview_bridge/message_handler.dart';

/// JS端关闭页面的处理器
class UserInfoHandler implements BridgeJavascriptMessageHandler {
  @override
  FutureOr<MessageHandlerJSONResult>? handleMessage(BridgeMessage message) {
    final user = defaultUserModel.user;
    if (user == null) {
      return null;
    }

    return {"userId": user.id, "invitationCode": user.inviteCode};
  }

  @override
  String get identifier => "getUserInfo";
}
