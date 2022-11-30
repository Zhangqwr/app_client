part of 'event_tracker.dart';

/// 专区相关的打点
extension EventTrackerSection on EventTracker {
  /// 点击专区页面的tab切换
  static clickCommonTabChange(BuildContext context, int? filterSort) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('common_click_tab_change',
        {'path_from': path_from, 'type_filter_sort': filterSort});
  }

  /// 点击专区页面的tab切换
  static clickSuitRecommendSection(
      BuildContext context, int? id, String? hashName) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('click_suit_recommend_section',
        {'path_from': path_from, 'resource_id': id, 'hash_name': hashName});
  }

  /// 点击专区页面的tab切换
  /// context context
  /// filterSort 对应菜单标识
  /// 点击物品的HashName
  static clickSectionListItem(
      BuildContext context, int? filterSort, String? hashName) async {
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('click_section_list_item', {
      'path_from': path_from,
      'type_filter_sort': filterSort,
      'hash_name': hashName
    });
  }

  /// 点击专区页面的tab切换
  /// context context
  /// weaponTypes 筛选的武器类型列表
  static clickSectionFilter(
      BuildContext context, List<String>? weaponTypes) async {
    final weaponTypesStr = (weaponTypes ?? []).join(',');
    final path_from = getCurrentRoutePath(context.router);
    EventTracker.unifiedReporting('click_section_list_filter',
        {'path_from': path_from, 'types': weaponTypesStr});
  }
}
