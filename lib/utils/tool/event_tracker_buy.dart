part of 'event_tracker.dart';

/// 购买相关的打点
extension EventTrackerBuy on EventTracker {
  /// 支付弹窗展示
  static payPanelShow(PageNameEnum fromPage, double price) async {
    EventTracker.unifiedReporting('pay_panel_show', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'price_section': EventTracker.formatPriceSection(price)
    });
  }

  /// 【弹窗】点击确认支付
  static payPanelConfirm(
      PageNameEnum fromPage, String payType, double price) async {
    EventTracker.unifiedReporting('pay_panel_confirm', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'pay_type': payType,
      'price_section': EventTracker.formatPriceSection(price)
    });
  }

  /// 【弹窗】余额不足点击充值
  static payPanelRecharge(PageNameEnum fromPage) async {
    EventTracker.unifiedReporting('pay_panel_recharge',
        {'from_page': PageNameEnumExtension.getPageNameByCode(fromPage)});
  }
}
