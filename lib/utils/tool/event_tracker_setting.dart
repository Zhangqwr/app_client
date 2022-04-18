part of 'event_tracker.dart';

/// 设置相关的打点
extension EventTrackerSetting on EventTracker {
  /// 设置页展示
  static enterSettingPage() async {
    EventTracker.unifiedReporting('enter_setting_page', null);
  }
  /// 账号信息页展示
  static enterAccountMsgPage() async {
    EventTracker.unifiedReporting('enter_account_msg_page', null);
  }
  /// 关于页面展示
  static enterAboutPage() async {
    EventTracker.unifiedReporting('enter_about_page', null);
  }
  /// steam设置页面展示
  static enterSteamSettingPage() async {
    EventTracker.unifiedReporting('enter_steam_setting_page', null);
  }
  /// 点击退出登录
  static clickLogoutBtn() async {
    EventTracker.unifiedReporting('click_logout_btn', null);
  }
  /// 点击退出登录弹窗点击确认
  static logoutPanelConfirm() async {
    EventTracker.unifiedReporting('logout_panel_confirm', null);
  }
  /// 关于页点击协议
  /// agreementType 具体的协议
  static clickAboutAgreementUrl(String agreementType) async {
    EventTracker.unifiedReporting('click_about_agreement_url', {'agreement_type': agreementType});
  }
  /// 账号信息页点击绑定手机
  /// state 绑定状态
  static clickBindPhoneBtn(bool state) async {
    EventTracker.unifiedReporting('click_bind_phone_btn', {'phone_bind_result': state ? '已绑定' : '未绑定'});
  }
  /// 点击获取验证码
  static clickBindPhoneSendCodeBtn() async {
    EventTracker.unifiedReporting('click_bind_phone_send_code_btn', null);
  }
  /// 点击确认绑定手机号
  /// state 绑定结果
  static clickBindPhoneConfirmBtn(bool state) async {
    EventTracker.unifiedReporting('click_bind_phone_confirm_btn', {'results_of_execution': state ? '成功' : '失败'});
  }
}