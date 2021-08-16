import 'package:guard/utils/otp_util.dart';

class OtpAuth {
  String? id;
  final String? type;
  final String label;
  late String secret;
  final String issuer;
  final String? algorithm;
  final String? digits;
  final String? period;

  OtpAuth(
      {this.id,
      this.type = 'totp',
      this.label = '',
      required this.secret,
      this.issuer = '',
      this.algorithm = 'SHA1',
      this.digits = '6',
      this.period = '30'});

  void setId(String newId) {
    id = newId;
  }

  factory OtpAuth.fromJson(Map<String, dynamic> json) {
    return OtpAuth(
      id: json["id"],
      type: json["type"],
      label: json["label"],
      secret: json["secret"],
      issuer: json["issuer"],
      algorithm: json["algorithm"],
      digits: json["digits"],
      period: json["period"],
    );
  }

  String url() {
    return OtpUtil.generateUrl(this.issuer, this.label, this.secret, Map());
  }

  String otp() {
    int ret = OtpUtil.recover2digit(secret);
    return ret.toString().padLeft(6, '0');
  }

  String display() {
    return '$issuer($label)';
  }

  Map<String, dynamic> toJson() {
    return {
      "id": this.id,
      "type": this.type,
      "label": this.label,
      "secret": this.secret,
      "issuer": this.issuer,
      "algorithm": this.algorithm,
      "digits": this.digits,
      "period": this.period,
    };
  }
}

class OtpAuthParser {
  static bool isValid(String otpauth) {
    try {
      Uri.parse(otpauth);
      return true;
    } catch (e) {
      return false;
    }
  }

  static OtpAuth parse(String otpauth) {
    Uri _parsed;
    String? type;
    String label;
    String? secret;
    String? _issuer;
    String? algorithm;
    String? digits;
    String? period;

    try {
      _parsed = Uri.parse(otpauth);

      type = _parsed.host;
      label = _parsed.pathSegments[0];
      _parsed.queryParameters.forEach((k, v) {
        switch (k) {
          case 'secret':
            {
              secret = v;
              break;
            }
          case 'issuer':
            {
              _issuer = v;
              break;
            }
          case 'algorithm':
            {
              algorithm = v;
              break;
            }
          case 'period':
            {
              period = v;
              break;
            }
        }
      });

      return OtpAuth(
          algorithm: algorithm,
          digits: digits,
          issuer: _issuer ?? '',
          label: label,
          period: period,
          secret: secret ?? '',
          type: type);
    } catch (e) {
      throw "Failed to parse qrcode";
    }
  }
}
