part of 'event_tracker.dart';

/// 设置相关的打点
extension EventTrackerCommon on EventTracker {
  /// 通用页面进入
  static commonPageEnter(
      {String? from, required String to, Object? ext}) async {
    EventTracker.unifiedReporting('common_page_enter', {
      if (from != null) 'path_from': from,
      'path_target': to,
      if (ext != null) 'ext': ext.toString(),
    });
  }

  /// 搜索结果
  static getSearchResult(String keyword, bool hasData) async {
    EventTracker.unifiedReporting('get_search_result',
        {'keyword': keyword, 'search_result': hasData ? '有结果' : '无结果'});
  }

  /// 进入后台
  static appTerminate(BuildContext context) async {
    try {
      final path_target = getCurrentRoutePath(context.router);
      if (path_target.isNotEmpty) {
        EventTracker.unifiedReporting(
            'custom_app_terminate', {'path_target': path_target});
      }
    } catch (_) {}
  }
}
