part of 'event_tracker.dart';

/// 设置相关的打点
extension EventTrackerCommon on EventTracker {
  /// 通用页面进入
  static commonPageEnter(String pathFrom, String pathTarget) async {
    EventTracker.unifiedReporting('common_page_enter',
        {'path_from': pathFrom, 'path_target': pathTarget});
  }

  /// 进入店铺设置页面
  static enterShopSettingPage({PageNameEnum? from, int? status}) {
    EventTracker.unifiedReporting('enter_shop_config_page', {
      'from_page':
          from == null ? '未知页面' : PageNameEnumExtension.getPageNameByCode(from),
      'shop_state': status == 0
          ? '开启中'
          : status == 1
              ? '封禁'
              : status == 2
                  ? '关闭'
                  : '未知'
    });
  }
}
