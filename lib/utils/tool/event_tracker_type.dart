part of 'event_tracker.dart';

/// 商城类型页相关的打点
extension EventTrackerType on EventTracker {
  /// 进入类型页
  static enterMallTypePage(String? hashName) async {
    EventTracker.unifiedReporting(
        'enter_mall_type_page', {'hash_name': hashName ?? ''});
  }

  /// 点击顶部物品
  static clickMallTypePageTopFilter(String? hashName) async {
    EventTracker.unifiedReporting(
        'click_mall_type_page_top_filter', {'hash_name': hashName ?? ''});
  }

  /// 点击tab切换
  static clickMallTypeTabChange(int filterSort) async {
    EventTracker.unifiedReporting(
        'click_mall_type_tab_change', {'type_filter_sort': filterSort});
  }
}
