part of 'event_tracker.dart';

/// 商城相关的打点
extension EventTrackerMarket on EventTracker {
  /// 点击商城首页顶部类型入口
  static clickTypeEnterBtn(String? hashName) async {
    EventTracker.unifiedReporting(
        'click_type_enter_btn', {'hash_name': hashName ?? ''});
  }

  /// 点击tab切换
  static clickMallTabChange(int filterSort) async {
    EventTracker.unifiedReporting(
        'click_mall_tab_change', {'type_filter_sort': filterSort});
  }
}
