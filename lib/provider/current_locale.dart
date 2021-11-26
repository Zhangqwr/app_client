import 'package:flutter/material.dart';

class CurrentLocale with ChangeNotifier {
  // 默认中文
  Locale _locale = const Locale('zh', 'CN');

  // 当前语言状态
  Locale get value => _locale;

  // 更新语言
  void setLocale(locale)
  {
    _locale = locale;
    notifyListeners();
  }
}
