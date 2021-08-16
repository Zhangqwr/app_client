import 'package:base32/base32.dart';
import 'package:otp/otp.dart';

class OtpUtil {
  static int recover2digit(String recover) {
    int now = DateTime.now().millisecondsSinceEpoch;
    return OTP.generateTOTPCode(base32.encodeString(recover), now,
        interval: 30, length: 6, algorithm: Algorithm.SHA1, isGoogle: true);
  }

  static String generateUrl(String? issuer, String? account, String secret,
      Map<String, dynamic> extraUrlProperties) {
    final _type = 'totp';
    final _secret = base32.encodeString(secret);
    final _issuer = base32.encodeString(issuer ?? '');
    final _digits = 6;

    final _algorithm = 'SHA1';
    String _extra = extraUrlProperties
        .map((key, value) => MapEntry(key, "&$key=$value"))
        .values
        .join('');

    return 'otpauth://$_type/$account?secret=$_secret&issuer=$_issuer&digits=$_digits&algorithm=$_algorithm$_extra';
  }
}
