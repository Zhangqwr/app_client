part of 'event_tracker.dart';

/// 库存相关的打点
extension EventTrackerInventory on EventTracker {
  /// 【弹窗】设置库存
  static inventoryPanelShow() async {
    EventTracker.unifiedReporting('inventory_panel_show', null);
  }

  /// 【弹窗】点击前往设置库存
  static inventoryPanelClickSetBtn() async {
    EventTracker.unifiedReporting('inventory_panel_click_set_btn', null);
  }

  /// 点击固定筛选项
  static clickInventoryFixedFilter() async {
    EventTracker.unifiedReporting('click_inventory_fixed_filter', null);
  }

  /// 点击全选
  static clickInventoryAllSelectBtn() async {
    EventTracker.unifiedReporting('click_inventory_all_select_btn', null);
  }

  /// 点击取消
  static clickInventoryCancelSelectBtn() async {
    EventTracker.unifiedReporting('click_inventory_cancel_select_btn', null);
  }

  /// 点击上架（库存列表）
  static clickInventoryPageArriveBtn(int pieces) async {
    EventTracker.unifiedReporting('click_inventory_page_arrive_btn', {
      'pieces_level': EventTrackerWant.formatPiecesLevel(pieces),
    });
  }

  /// 点击上架失败（库存列表）
  static inventoryPageArriveFail({String? reason}) async {
    if (reason != null && reason.isNotEmpty) {
      EventTracker.unifiedReporting('inventory_page_arrive_fail', {
        'check_fail_reason': reason,
      });
    }
  }

  /// 【离线弹窗】店铺离线
  static shopOfflinePanelShow() async {
    EventTracker.unifiedReporting('shop_offline_panel_show', null);
  }

  /// 【离线弹窗】点击继续上架
  static clickShopOfflinePanelContinue() async {
    EventTracker.unifiedReporting('click_shop_offline_panel_continue', null);
  }

  /// 点击一键定价
  static clickArriveOneKeySetPriceBtn(int pieces) async {
    EventTracker.unifiedReporting('click_arrive_one_key_set_price_btn', {
      'pieces_level': EventTrackerWant.formatPiecesLevel(pieces),
    });
  }

  /// 定价页点击价格输入框
  static clickConfirmPriceItemInput(double price) async {
    EventTracker.unifiedReporting('click_confirm_price_item_input',
        {'price_section': EventTracker.formatPriceSection(price)});
  }

  /// 点击上架
  static clickConfirmPricePageArriveBtn() async {
    EventTracker.unifiedReporting('click_confirm_price_page_arrive_btn', null);
  }

  /// 【弹窗】确认上架
  static confirmPricePageArriveResult(String result) async {
    EventTracker.unifiedReporting('confirm_price_page_arrive_result', {
      'arrive_result': result,
    });
  }

  /// 确认上架失败
  /// reason 失败原因
  static confirmPricePageArriveFail({String? reason}) {
    if (reason != null && reason.isNotEmpty) {
      EventTracker.unifiedReporting('confirm_price_page_arrive_fail', {
        'check_fail_reason': reason,
      });
    }
  }
}
