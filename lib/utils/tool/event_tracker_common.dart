part of 'event_tracker.dart';

/// 设置相关的打点
extension EventTrackerCommon on EventTracker {
  /// 通用页面进入
  static commonPageEnter(String pathFrom, String pathTarget) async {
    EventTracker.unifiedReporting('common_page_enter',
        {'path_from': pathFrom, 'path_target': pathTarget});
  }

  /// 搜索结果
  static getSearchResult(String keyword, bool hasData) async {
    EventTracker.unifiedReporting('get_search_result',
        {'keyword': keyword, 'search_result': hasData ? '有结果' : '无结果'});
  }
}
