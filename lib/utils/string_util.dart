/*
字符串是否有效（有值，并且不为空）
input 输入字符串
*/
import 'package:intl/intl.dart';

bool strIsEffective(String? input) {
  if (input != null && input.isNotEmpty) {
    return true;
  }
  return false;
}

/*
根据字符串key获取I10n
key 输入字符串
*/
String strToI10n(String key) {
  if (key.isNotEmpty) {
    return Intl.message(
      key,
      name: key,
      desc: '',
      args: [],
    );
  }
  return "";
}
