import 'package:cs2go_app/utils/tool/event_tracker.dart';

/// 通用筛选器相关的打点
extension EventTrackerDeepLink on EventTracker {
  static receiveDeepLink(String deeplink) {
    EventTracker.unifiedReporting('handle_deeplink', {"link": deeplink});
  }
}
