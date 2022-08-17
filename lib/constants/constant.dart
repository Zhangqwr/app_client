import 'package:flutter/foundation.dart';

class Constant {
  /// App运行在Release环境时，inProduction为true；当App运行在Debug和Profile环境时，inProduction为false
  static const bool inProduction = kReleaseMode;

  static bool isDriverTest = false;
  static bool isUnitTest = false;

  static const String data = 'data';
  static const String message = 'message';
  static const String code = 'code';

  static const String keyGuide = 'keyGuide';
  static const String phone = 'phone';
  static const String accessToken = 'accessToken';
  static const String refreshToken = 'refreshToken';

  static const String theme = 'AppTheme';
  static const String locale = 'locale';
  static const String timer = 'timer';

  /// 发送绑定手机的验证码对应的key（key+手机号）
  /// countryCode 国家代码
  /// phoneNumber 手机号码
  /// 对应的key
  static String getSendCodeBindPhoneKey(
      {required String countryCode, required String phoneNumber}) {
    return 'sendCodeBindPhone' + countryCode + phoneNumber;
  }

  static const int phoneVerificationCodeLength = 4; // 手机验证码4位
}
