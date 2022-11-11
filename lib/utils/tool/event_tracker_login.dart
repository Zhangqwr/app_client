part of 'event_tracker.dart';

/// 登录相关的打点
extension EventTrackerLogin on EventTracker {
  /// 点击登录
  static clickLoginBtn() async {
    EventTracker.unifiedReporting('click_login_btn', null);
  }

  /// 点击协议
  static clickAgreementUrl(String agreementType) async {
    EventTracker.unifiedReporting(
        'click_agreement_url', {'agreement_type': agreementType});
  }

  /// 登录成功
  static loginSuccess() async {
    EventTracker.unifiedReporting(
      'login_success',
      null,
      reportToFirebase: false,
    );
    EventTracker.firebaseAnalytics.logLogin();
    gtag.logLogin(null);
  }

  /// 注册成功
  static registerSuccess() async {
    EventTracker.unifiedReporting('register_success', null,
        reportToFacebook: false, reportToFirebase: false);
    if (!kIsWeb) {
      EventTracker.facebookAppEvents.logCompletedRegistration();
    } else {
      EventTracker.facebookPixel.logCompletedRegistration();
      gtag.logRegister(null);
    }
    EventTracker.firebaseAnalytics.logSignUp(signUpMethod: "Steam");
  }
}
