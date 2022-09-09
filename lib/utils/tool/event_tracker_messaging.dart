import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/foundation.dart';

/// 通知相关
extension EventTrackerMessage on EventTracker {
  /// 查看通知
  static revealNotification(String? message) async {
    EventTracker.unifiedReporting('click_notification', null,
        reportToFacebook: false);
    if (!kIsWeb) {
      /// action 为了避免iOS崩溃填写的占位值
      EventTracker.facebookAppEvents.logPushNotificationOpen(
          payload: {"message": message}, action: "NONE");
    }
  }
}
