part of 'event_tracker.dart';

/// 求购页相关的打点
extension EventTrackerWant on EventTracker {
  /// 正在求购页面展示
  static enterWantingPage() async {
    EventTracker.unifiedReporting('enter_wanting_page', null);
  }

  /// 求购记录页展示
  static enterWantListPage() async {
    EventTracker.unifiedReporting('enter_want_list_page', null);
  }

  /// 发起求购页展示
  static enterWantLaunchPage() async {
    EventTracker.unifiedReporting('enter_want_launch_page', null);
  }

  /// 求购详情页展示
  static enterWantDetailPage(PageNameEnum fromPage, String wantState) async {
    EventTracker.unifiedReporting('enter_want_detail_page', {
      'from_page': PageNameEnumExtension.getPageNameByCode(fromPage),
      'want_state': wantState
    });
  }

  /// 求购详情页展示
  /// [routeName]来源的路由名称
  static enterWantDetailPageByRoute(String? routeName, String wantState) async {
    EventTracker.unifiedReporting('enter_want_detail_page',
        {'from_page': routeName ?? "UNKNOWN", 'want_state': wantState});
  }

  /// 点击确认求购
  /// hashName  物品hashName
  /// weaponType  物品类型
  /// pieces  求购数量
  /// price 求购金额
  static clickWantLaunchConfirmBtn({
    required String hashName,
    required String weaponType,
    required int pieces,
    required double price,
  }) async {
    EventTracker.unifiedReporting('click_want_launch_confirm_btn', {
      'pieces_level': formatPiecesLevel(pieces),
      'price_section': EventTracker.formatPriceSection(price),
      'hash_name': hashName,
      'weapon_type': weaponType
    });
  }

  /// 求购发起成功
  static wantLaunchSuccess() {
    EventTracker.unifiedReporting('want_launch_success', {});
  }

  /// 求购发起失败
  /// reason 失败原因
  static wantLaunchFail({String? reason}) {
    if (reason != null && reason.isNotEmpty) {
      EventTracker.unifiedReporting('want_launch_fail', {
        'check_fail_reason': reason,
      });
    }
  }

  /// 根据求购数量格式化求购数量区间
  /// 具体求购数量
  static String formatPiecesLevel(int pieces) {
    String result = '';
    if (pieces < 10) {
      result = '0~10';
    } else if (pieces < 30) {
      result = '10~30';
    } else if (pieces < 70) {
      result = '30~70';
    } else if (pieces < 100) {
      result = '70~100';
    } else {
      result = '100~∞';
    }
    return result;
  }
}
