import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:hex/hex.dart';

abstract class Encrypt {
  static String toHexString(List<int> data) {
    return HEX.encode(data);
  }

  static String hashStringSHA256(String input) {
    var bytes = utf8.encode(input);
    var digest = sha256.convert(bytes);
    return toHexString(digest.bytes);
  }
}
