part of 'event_tracker.dart';

/// 收藏相关的打点
extension EventTrackerCollect on EventTracker {
  /// 关注单品页面展示
  static enterSkuCollectPage() async {
    EventTracker.unifiedReporting('enter_sku_collect_page', null);
  }

  /// 点击购买
  static clickSkuCollectBuyBtn() async {
    EventTracker.unifiedReporting('click_sku_collect_buy_btn', null);
  }

  /// 点击前往市场
  static clickSkuCollectEnterMallBtn() async {
    EventTracker.unifiedReporting('click_sku_collect_enter_mall_btn', null);
  }

  /// 收藏品类页面展示
  static enterSpuCollectPage() async {
    EventTracker.unifiedReporting('enter_spu_collect_page', null);
  }

  /// 点击饰品卡片
  static clickSpuCollectCard() async {
    EventTracker.unifiedReporting('click_spu_collect_card', null);
  }
}
