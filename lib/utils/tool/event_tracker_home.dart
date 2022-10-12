part of 'event_tracker.dart';

/// 首页相关的打点
extension EventTrackerHome on EventTracker {
  /// 点击首页banner
  static clickHomeBanner(int clickIndex) async {
    EventTracker.unifiedReporting(
        'click_home_banner', {'click_index': clickIndex});
  }

  /// 点击精选饰品更多
  static clickRecommendMoreBtn() async {
    EventTracker.unifiedReporting('click_recommend_more_btn', null);
  }

  /// 首页精选饰品翻页次数
  static recommendLoadMore(int page) async {
    EventTracker.unifiedReporting('recommend_load_more', {'page_num': page});
  }
}
