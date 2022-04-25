part of 'event_tracker.dart';

/// 注册相关的打点
extension EventTrackerRegister on EventTracker {
  /// 进入交易设置页
  static registerEnterTradeSetPage() async {
    EventTracker.unifiedReporting('register_enter_trade_set_page', null);
  }

  /// 点击一键设置
  static registerClickOneKeySet() async {
    EventTracker.unifiedReporting('register_click_one_key_set', null);
  }

  /// 点击一键设置的结果
  static registerOneKeySetResult(int result, double time) async {
    EventTracker.unifiedReporting('register_one_key_set_result', {
      'register_set_result': result,
      'load_time_level': formatLoadTimeLevel(time),
    });
  }

  /// 点击完成设置
  static registerClickFinishSetBtn() async {
    EventTracker.unifiedReporting('register_click_finish_set_btn', null);
  }

  /// 点击跳过
  static registerClickSkipBtn() async {
    EventTracker.unifiedReporting('register_click_skip_btn', null);
  }

  /// 【弹窗】点击确认跳过
  static registerClickPopupSkipBtn(int result) async {
    EventTracker.unifiedReporting('register_click_popup_skip_btn', {
      'register_set_result': result,
    });
  }

  /// 交易流程点击上一步
  static registerClickSecondTradeFlowInfoLastStepBtn() async {
    EventTracker.unifiedReporting(
        'register_click_SecondTradeFlowInfoLastStep_btn', null);
  }

  /// 根据加载时间格式化加载时间区间
  /// 加载时间
  static String formatLoadTimeLevel(double? time) {
    if (time == null) {
      return '';
    }
    String result = '';
    if (time < 3) {
      result = '0~3';
    } else if (time < 7) {
      result = '3~7';
    } else {
      result = '7~∞';
    }
    return result;
  }

  /// 通用页面进入
// static commonPageEnter(String pathFrom, String pathTarget) async {
//   EventTracker.unifiedReporting('common_page_enter', {'path_from': pathFrom, 'path_target': pathTarget});
// }
}
