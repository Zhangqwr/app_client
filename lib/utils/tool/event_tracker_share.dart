part of 'event_tracker.dart';

/// 商城类型页相关的打点
extension EventTrackerShare on EventTracker {
  /// 点击分享按钮
  static clickShareBtn({required String? current, String? customMark}) async {
    if (current != null) {
      EventTracker.unifiedReporting('share_content', {
        'share_state': 'start',
        'path_from': current,
        'custom_mark': customMark
      });
    }
  }

  /// 点击分享按钮
  static clickShareChannelBtn(
      {required String? current,
      required String channel,
      String? customMark}) async {
    if (current != null) {
      EventTracker.unifiedReporting('share_content', {
        'share_state': 'end',
        'path_from': current,
        'share_channel': channel,
        'custom_mark': customMark
      });
    }
  }
//
// /// 点击顶部物品
// static clickMallTypePageTopFilter(String? hashName) async {
//   EventTracker.unifiedReporting(
//       'click_mall_type_page_top_filter', {'hash_name': hashName ?? ''});
// }
//
// /// 点击tab切换
// static clickMallTypeTabChange(int filterSort) async {
//   EventTracker.unifiedReporting(
//       'click_mall_type_tab_change', {'type_filter_sort': filterSort});
// }
}
