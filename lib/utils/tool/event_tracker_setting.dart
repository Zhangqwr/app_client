part of 'event_tracker.dart';

/// 设置相关的打点
extension EventTrackerSetting on EventTracker {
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
    EventTracker.unifiedReporting(
        'click_about_agreement_url', {'agreement_type': agreementType});
  }

  /// 账号信息页点击绑定手机
  /// state 绑定状态
  static clickBindPhoneBtn(bool state) async {
    EventTracker.unifiedReporting(
        'click_bind_phone_btn', {'phone_bind_result': state ? '已绑定' : '未绑定'});
  }

  /// 点击获取验证码
  static clickBindPhoneSendCodeBtn() async {
    EventTracker.unifiedReporting('click_bind_phone_send_code_btn', null);
  }

  /// 点击确认绑定手机号
  /// state 绑定结果
  static clickBindPhoneConfirmBtn(bool state) async {
    EventTracker.unifiedReporting('click_bind_phone_confirm_btn',
        {'results_of_execution': state ? '成功' : '失败'});
  }

  /// 店铺设置页展示
  /// fromPage 来源页面
  /// state 开启状态 0开启，1封禁，2关闭
  static enterShopSettingPage({PageNameEnum? from, int? status}) {
    EventTracker.unifiedReporting('enter_shop_config_page', {
      'from_page':
          from == null ? '未知页面' : PageNameEnumExtension.getPageNameByCode(from),
      'shop_state': status == 0
          ? '开启中'
          : status == 1
              ? '封禁'
              : status == 2
                  ? '关闭'
                  : '未知'
    });
  }

  /// 点击设置店铺
  /// agreementType 具体的协议
  static clickShopConfigChangeBtn(bool state) async {
    EventTracker.unifiedReporting(
        'click_shop_config_change_btn', {'shop_state': state ? '开启中' : '离线'});
  }
}
