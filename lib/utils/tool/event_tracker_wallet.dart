import 'package:cs2go_app/utils/tool/event_tracker.dart';

/// 钱相关打点
extension EventTrackerWallet on EventTracker {
  /// 开始充值
  static startRecharge() async {
    EventTracker.unifiedReporting('wallet_recharge_start', null);
  }

  /// 充值成功
  static rechargeSuccess() async {
    EventTracker.unifiedReporting('wallet_recharge_success', null);
  }

  /// 充值失败
  static rechargeFail() async {
    EventTracker.unifiedReporting('wallet_recharge_fail', null);
  }
}
