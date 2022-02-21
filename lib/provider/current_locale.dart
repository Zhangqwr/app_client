import 'package:flutter/material.dart';

class CurrentLocale with ChangeNotifier {
  // 默认中文
  Locale _locale = const Locale('zh', 'CN');

  // 当前语言状态
  Locale get value => _locale;

  // 更新语言
  void setLocale(locale) {
    _locale = locale;
    notifyListeners();
  }

  // 根据对应的code设置语言
  // languageCode 语言编码
  // countryCode 国家、城市编码（可为空）
  bool setLocalByCode(String languageCode, String countryCode) {
    if (_locale.languageCode != countryCode) {
      setLocale(Locale(languageCode, countryCode));
      return true;
    }
    return false;
  }
}
