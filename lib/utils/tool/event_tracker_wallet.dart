import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';

/// 钱相关打点
extension EventTrackerWallet on EventTracker {
  /// 充值页面展示（属于钱包的子页面）
  static showRechargePage() async {
    EventTracker.unifiedReporting('show_recharge_page', null);
  }

  /// 提现页面展示（属于钱包的子页面）
  static showWithdrawPage() async {
    EventTracker.unifiedReporting('show_withdraw_page', null);
  }

  /// 开始充值
  static startRecharge() async {
    EventTracker.unifiedReporting('wallet_recharge_start', null);
  }

  /// 确认充值
  static confirmRecharge() async {
    EventTracker.unifiedReporting('wallet_recharge_confirm', null);
  }

  /// 充值成功
  /// price 充值金额
  static rechargeSuccess(double price) async {
    String currency = defaultUserModel.currency();
    EventTracker.unifiedReporting(
        "wallet_recharge_success", {"price": price, "currency": currency});
  }

  /// 充值失败
  static rechargeFail() async {
    EventTracker.unifiedReporting('wallet_recharge_fail', null);
  }

  /// 确认绑定银行卡
  static confirmBindCard() async {
    EventTracker.unifiedReporting('confirm_bind_card', null);
  }

  /// 确认提现
  static walletWithdrawConfirm() async {
    EventTracker.unifiedReporting('wallet_withdraw_confirm', null);
  }

  /// 展示TrueMoney的OTP输入页面
  static showTureMoneyOtpInput() async {
    EventTracker.unifiedReporting('show_ture_money_otp_input', null);
  }
}
