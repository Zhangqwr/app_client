part of 'event_tracker.dart';

/// 专区相关的打点
extension EventTrackerSection on EventTracker {
  /// 点击专区页面的tab切换
  static clickCommonTabChange(BuildContext context, int? filterSort) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('common_click_tab_change',
        {'path_from': path_from, 'type_filter_sort': filterSort});
  }
}
