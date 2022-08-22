part of 'event_tracker.dart';

/// 在售页相关的打点
extension EventTrackerSelling on EventTracker {
  /// 在售页详情展示
  static showMallSellingDetail(String? hashName, String? weaponType) async {
    EventTracker.unifiedReporting('show_mall_selling_detail', {
      'hash_name': hashName ?? '',
      'weapon_type': weaponType ?? '',
    });
  }

  /// 品类收藏
  static spuCollect(String hashName, bool flag) async {
    EventTracker.unifiedReporting('spu_collect', {
      'hash_name': hashName,
      'collect_state': flag ? '收藏' : '取消收藏',
    });
  }

  /// 在售页加载数据
  static mallSellingLoadData(String? hashName, bool hasData) async {
    if (hashName != null) {
      EventTracker.unifiedReporting('mall_selling_load_data', {
        'hash_name': hashName,
        'result_has_data': hasData ? '有内容' : '无内容',
      });
    }
  }

  /// 点击外观筛选项
  static clickMallSellingExteriorFilter(String? categoryExterior) async {
    if (categoryExterior != null) {
      EventTracker.unifiedReporting('click_mall_selling_exterior_filter',
          {'category_exterior': categoryExterior});
    }
  }

  /// 点击固定筛选项
  /// key (sort_排序、exterior_value_磨损区间、fade_phase_渐变区间)
  static clickMallSellingFixedFilter(String key, dynamic value) async {
    if (value != null) {
      String keyStr = 'type_filter_' + key;
      EventTracker.unifiedReporting(
          'click_mall_selling_fixed_filter', {keyStr: value});
    }
  }

  /// 点击购买
  static clickMallSellingBuyBtn(
      String? hashName, String? weaponType, bool hadLogin) async {
    if (hashName != null) {
      EventTracker.unifiedReporting('click_mall_selling_buy_btn', {
        'hash_name': hashName,
        'weapon_type': weaponType ?? '',
        'login_state': hadLogin ? '已登录' : '未登录',
      });
    }
  }

  /// 点击我要求购
  static clickMallSellingWantBtn() async {
    EventTracker.unifiedReporting('click_mall_selling_want_btn', null);
  }

  /// tab切换
  static clickMallSellingTabChange(String menuType) async {
    EventTracker.unifiedReporting('click_mall_selling_tab_change',
        {'mall_selling_menu_tag_type': menuType});
  }

  /// 点击供应按钮
  static clickMallSellingSupplyBtn() async {
    EventTracker.unifiedReporting('click_mall_selling_supply_btn', null);
  }

  /// 【弹窗】供应弹窗
  static supplyPanelShow() async {
    EventTracker.unifiedReporting('supply_panel_show', null);
  }

  /// 【弹窗】供应弹窗确认
  static supplyPanelConfirm({
    String? hashName,
    required double price,
    required int pieces,
  }) async {
    EventTracker.unifiedReporting('supply_panel_confirm', {
      'hash_name': hashName ?? '',
      'price_section': EventTracker.formatPriceSection(price),
      'pieces_level': EventTrackerWant.formatPiecesLevel(pieces),
    });
  }

  /// 【弹窗】供应成功之后的令牌确认
  static supplyGuideTokenConfirm({
    String? hashName,
    required double price,
    required int pieces,
  }) async {
    EventTracker.unifiedReporting('supply_guide_token_confirm', {
      'hash_name': hashName ?? '',
      'price_section': EventTracker.formatPriceSection(price),
      'pieces_level': EventTrackerWant.formatPiecesLevel(pieces),
    });
  }

  /// 点击成交历史详情
  static clickSellingHistoryItem(String? hashName) async {
    if (hashName != null) {
      EventTracker.unifiedReporting('click_selling_history_item', {
        'hash_name': hashName,
      });
    }
  }
}
