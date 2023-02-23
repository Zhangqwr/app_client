abstract class WebViewConstants {
  /// 按steam 页面可分为：openid登录、页面登录、个人主页、获取api kay、获取交易链接、获取/设置库存公开状态
  static String getAccountInfoJs =
      'window.document.querySelector("pre").innerText';

  static String clickRememberMeJs = """
  (function () {
    const e = window.document.getElementById('remember_login');
    if (e) {
      e.click();
    }
  })();
  """;
  static String scrollToTopJs = 'document.documentElement.scrollTop = 0;';
  static String getTradeLinkJs =
      'window.document.getElementById("trade_offer_access_url").value';
  static String getApiKeyJs =
      'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';

  static String inventoryVisibilityJs =
      "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit')";

  static String inventoryJson1 =
      "window.document.getElementsByClassName('ProfilePrivacyDropDown')[1].click()";
  static String inventoryJson2 =
      "window.document.getElementsByClassName('contextMenuItem')[0].click()";
  static String inventoryJson3 =
      "window.document.getElementsByClassName('ProfilePrivacyDropDown')[4].click()";

  static String webTradeEligibilityPrefix =
      "%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A";
  static String webTradeEligibilityPostfix = "%7D";
  static String steamUserAgent =
      "Mozilla/5.0 (iPhone; CPU iPhone OS 15_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148";

  /// paysolution
  static String paySolutionEntrance = "https://pay.sn/cs2go/";
  static String paySolutionMainPage =
      "https://payment.paysolutions.asia/payment/payment.aspx";
  static String paySolutionQRCode =
      "https://payment.paysolutions.asia/payment/qrcode.aspx";
  static String paySolutionTrueMoneyOTP =
      "https://payment.paysolutions.asia/tmapi/tm/otp";
  static String paySolutionTrueMoneyResult =
      "https://payment.paysolutions.asia/tmapi/tm/submit";
}
