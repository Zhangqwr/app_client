import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/foundation.dart';

/// 通知相关
extension EventTrackerMessage on EventTracker {
  /// 查看通知
  static revealNotification(String? message) async {
    EventTracker.unifiedReporting('click_notification', null,
        reportToFacebook: false);
    if (!kIsWeb) {
      EventTracker.facebookAppEvents
          .logPushNotificationOpen(payload: {"message": message});
    }
  }
}
