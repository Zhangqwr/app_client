import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrentLocale with ChangeNotifier {
  // 初始化语言状态
  Locale? _initLocale;

  // 初始化语言状态
  Locale? get initLocal => _initLocale;

  // 默认中文
  Locale _locale = const Locale('zh', 'CN');

  // 当前语言状态
  Locale get value => _locale;

  CurrentLocale() {
    // var keywords = await LocalStorage.getString(LocalStorage.keyWord);
  }

  // 异步初始化默认设置
  Future<void> initDefaultSetting() async {
    // 读取并设置保存的语言Code
    final savedKeyIntl = await LocalStorage.getString(LocalStorage.keyIntl);
    if (savedKeyIntl != null) {
      final codeList = savedKeyIntl.split(',');
      String? languageCode;
      if (codeList.isNotEmpty) {
        languageCode = codeList[0];
      }

      var supports = S.delegate.supportedLocales;
      for (var element in supports) {
        if (element.languageCode == languageCode) {
          // Log.d('获取到初始化配置$languageCode');
          _initLocale = element;
          _locale = element;
          Intl.defaultLocale = element.toString();
          S.load(element);
        }
      }

      // 保存的状态无效
      if (_initLocale == null) {
        LocalStorage.remove(LocalStorage.keyIntl);
      }
    }
  }

  // 更新语言
  // locale 语言对象
  // noUpdate 只设置不刷新
  Future<void> setLocale(Locale locale, {bool? noUpdate}) async {
    _locale = locale;
    Intl.defaultLocale = locale.toString();
    S.load(locale);

    // 持久化语言配置
    List<String> codeList = [];
    String languageCode = locale.languageCode;
    String? countryCode = locale.countryCode;

    codeList.add(languageCode);
    if (countryCode != null) {
      codeList.add(countryCode);
    }
    final savedKeyIntl = codeList.join(',');
    await LocalStorage.saveString(LocalStorage.keyIntl, savedKeyIntl);
    // Log.d('保存配置');

    if (noUpdate != true) {
      // Log.d('刷新配置');
      notifyListeners();
    }
  }

  // 根据对应的code设置语言
  // languageCode 语言编码
  // countryCode 国家、城市编码（可为空）
  // noUpdate 只设置不刷新
  Future<bool> setLocalByCode(String languageCode, String? countryCode,
      {bool? noUpdate}) async {
    if (_locale.languageCode != languageCode) {
      await setLocale(Locale(languageCode, countryCode), noUpdate: noUpdate);
      return true;
    }
    return false;
  }

  // 根据Material回调设置语言环境（只有第一次启动设置才有效）
  void setLocalByLocaleResolutionCallback(
      Locale? locale, Iterable<Locale> supportedLocales) {
    // Log.d('deviceLocale: $locale, $supportedLocales');

    if (locale != null) {
      String languageCode = locale.languageCode;
      var supportedLanguageCodes =
          supportedLocales.map((e) => e.languageCode).toList();
      final isSupport = supportedLanguageCodes.contains(languageCode);
      if (isSupport) {
        LocalStorage.getString(LocalStorage.keyIntl).then((value) {
          // 没有保存过
          if (value == null) {
            setLocalByCode(languageCode, null, noUpdate: true);
          }
        });
      }
    }
  }
}
