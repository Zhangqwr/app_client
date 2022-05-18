part of 'event_tracker.dart';

/// 订单相关的打点
extension EventTrackerOrder on EventTracker {
  /// 点击订单详情
  static enterOrderDetailPage(PageNameEnum? fromPage, int orderStatus) async {
    EventTracker.unifiedReporting('enter_order_detail_page', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'order_state': orderStatus,
    });
  }

  /// 点击订单详情页操作按钮
  static clickOrderDetailOperationBtn(String actionType) async {
    EventTracker.unifiedReporting('click_order_detail_operation_btn', {
      'order_detail_action_type': actionType,
    });
  }
}
