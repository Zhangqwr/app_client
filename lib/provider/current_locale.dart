import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/*
当前项目所支持的全部语言
每新增一门语言都需要增加对应的标识
当前可用于处理不同语言下加载不同图片
 */
enum SupportedLocales { zh, th }

class CurrentLocale with ChangeNotifier {
  // 默认泰文（如果不支持当前系统语言）
  Locale defaultLocal = const Locale('th', null);

  // 当前语言环境（null代表第一次，没有设置对应语言）
  Locale? _locale;

  // 当前语言状态
  Locale? get value => _locale;

  // 当前语言对应的enum状态
  SupportedLocales get localeEnum {
    // 默认当做英文环境
    SupportedLocales value = SupportedLocales.th;
    if (_locale != null) {
      switch (_locale!.languageCode) {
        // case 'en':
        //   value = SupportedLocales.en;
        //   break;
        case 'th':
          value = SupportedLocales.th;
          break;
        case 'zh':
          value = SupportedLocales.zh;
          break;
        default:
          Log.e('当前语言需要适配');
          break;
      }
    }
    return value;
  }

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

      var supports = CurrentLocale.customSupportedLocales;
      for (var element in supports) {
        if (element.languageCode == languageCode) {
          // Log.d('获取到初始化配置$languageCode');
          _locale = element;
          S.load(element);
        }
      }

      // 保存的状态无效
      if (_locale == null) {
        LocalStorage.remove(LocalStorage.keyIntl);
      }
    }
  }

  // 更新语言
  // locale 语言对象
  // noUpdate 只设置不刷新
  Future<void> setLocale(Locale locale, {bool? noUpdate}) async {
    _locale = locale;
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

  /// 根据对应的code设置语言
  /// languageCode 语言编码
  /// countryCode 国家、城市编码（可为空）
  /// noUpdate 只设置不刷新
  /// forceUpdate 强制刷新（启动时，识别到不支持系统语言的国际化，所以要强制刷新）
  Future<bool> setLocalByCode(String languageCode, String? countryCode,
      {bool? noUpdate, bool? forceUpdate}) async {
    if (_locale?.languageCode != languageCode || forceUpdate == true) {
      await setLocale(Locale(languageCode, countryCode), noUpdate: noUpdate);
      return true;
    }
    return false;
  }

  // 根据Material回调设置语言环境（只有第一次启动设置才有效）
  Locale setLocalByLocaleResolutionCallback(
      Locale? locale, Iterable<Locale> supportedLocales) {
    // Log.d('deviceLocale: $locale, $supportedLocales');

    if (locale != null) {
      String languageCode = locale.languageCode;
      var supportedLanguageCodes =
          supportedLocales.map((e) => e.languageCode).toList();
      final isSupport = supportedLanguageCodes.contains(languageCode);
      // 识别到支持当前系统语言（只保存一下信息，不需要刷新）
      if (isSupport) {
        // 更新一下缓存信息，不需要刷新
        if (value?.languageCode != locale.languageCode) {
          setLocalByCode(languageCode, null, noUpdate: true);
        }
        return locale;
      }
      // 不支持
      else {
        if (value?.languageCode != defaultLocal.languageCode) {
          setLocalByCode(defaultLocal.languageCode, null, noUpdate: true);
        }
        return defaultLocal;
      }
    } else {
      return defaultLocal;
    }
  }

  /// 移除对英语的支持(2022.4.22)
  static List<Locale> get customSupportedLocales {
    List<Locale> result = S.delegate.supportedLocales
        .where((element) => kIsWeb || element.languageCode != 'en')
        .toList();
    return result;
  }
}

late final CurrentLocale currentLocale = CurrentLocale();
