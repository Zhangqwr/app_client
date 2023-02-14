part of 'event_tracker.dart';

/// 通用筛选器相关的打点
extension EventTrackerCommonFilter on EventTracker {
  /// 打开筛选器
  static openFilterPanel(PageNameEnum fromPage) async {
    EventTracker.unifiedReporting('open_filter_panel', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
    });
  }

  /// 【弹窗】商城筛选器确认
  static clickFilterPanelConfirm(
      {required PageNameEnum fromPage,
      required bool hasData,
      required FilterRequestParameter filterParamsModel}) async {
    Map<String, dynamic> filterParams = {
      'filter_params_min_price': EventTracker.formatPriceSection(
          filterParamsModel.minPrice?.toDoubleOr(0)),
      'filter_params_max_price': EventTracker.formatPriceSection(
          filterParamsModel.maxPrice?.toDoubleOr(0)),
      'filter_params_min_exterior':
          EventTrackerCommonFilter.formatExteriorValueLevel(
              filterParamsModel.minExterior?.toDoubleOr(0)),
      'filter_params_max_exterior':
          EventTrackerCommonFilter.formatExteriorValueLevel(
              filterParamsModel.maxExterior?.toDoubleOr(0)),
      'filter_params_paint_seed': filterParamsModel.paintSeed,
      'filter_params_is_sticker': filterParamsModel.stickers,
      'filter_params_is_patch': filterParamsModel.clothChapter,
      'filter_params_is_nameable': filterParamsModel.rename,
      'filter_params_type': filterParamsModel.type,
      'filter_params_hero': filterParamsModel.hero,
      'filter_params_slot': filterParamsModel.slot,
      'filter_params_rarity': filterParamsModel.rarity,
      'filter_params_exterior': filterParamsModel.exterior,
      'filter_params_quality': filterParamsModel.quality,
      'filter_params_item_set': filterParamsModel.itemSet,
      'filter_params_phase': filterParamsModel.phase,
    };

    Map<String, dynamic> params = {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'result_has_data': hasData ? '有结果' : '无结果'
    };

    // 赋值有效的筛选项参数
    for (var key in filterParams.keys) {
      final value = filterParams[key];
      // 不等于null时有效
      bool valueEffective = value != null;
      // 有效时，再判断作为字符串是否有效
      if (valueEffective) {
        if (value is String) {
          valueEffective = value.isNotEmpty;
        }
      }
      if (valueEffective) {
        params[key] = value;
      }
    }
    EventTracker.unifiedReporting('click_filter_panel_confirm', params);
  }

  /// 点击重置
  static clickFilterPanelReset(
      PageNameEnum fromPage, int labelNumber, bool byFilterResult) async {
    EventTracker.unifiedReporting('click_filter_panel_reset', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'result_label_number_level': formatLabelNumberLevel(labelNumber),
      'by_filter_result': byFilterResult ? 1 : 0
    });
  }

  /// 点击关闭筛选标签
  static clickFilterPanelClose(PageNameEnum fromPage, int labelNumber) async {
    EventTracker.unifiedReporting('click_filter_panel_close', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'result_label_number_level': formatLabelNumberLevel(labelNumber)
    });
  }

  /// 根据具体标签数量格式化标签区间
  /// 具体标签数量
  static String formatLabelNumberLevel(int labelNumber) {
    String result = '';
    if (labelNumber < 3) {
      result = '0~3';
    } else if (labelNumber < 7) {
      result = '3~7';
    } else if (labelNumber < 15) {
      result = '7~15';
    } else {
      result = '15~∞';
    }
    return result;
  }

  /// 根据具体磨损度格式化磨损区间
  /// 具体磨损度
  static String formatExteriorValueLevel(double? exteriorValue) {
    if (exteriorValue == null) {
      return '';
    }
    String result = '';
    if (exteriorValue < 0.07) {
      result = '0~0.07';
    } else if (exteriorValue < 0.15) {
      result = '0.07~0.15';
    } else if (exteriorValue < 0.38) {
      result = '0.15~0.38';
    } else if (exteriorValue < 0.45) {
      result = '0.38~0.45';
    } else {
      result = '0.45~1.0';
    }
    return result;
  }
}
