// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `appName`
  String get appName {
    return Intl.message(
      'appName',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `language {name}`
  String currentLanguage(Object name) {
    return Intl.message(
      'language $name',
      name: 'currentLanguage',
      desc: '',
      args: [name],
    );
  }

  /// `{param1} , s {param2}`
  String testTwoParameters(Object param1, Object param2) {
    return Intl.message(
      '$param1 , s $param2',
      name: 'testTwoParameters',
      desc: '',
      args: [param1, param2],
    );
  }

  /// `首页en`
  String get tabBarItemHome {
    return Intl.message(
      '首页en',
      name: 'tabBarItemHome',
      desc: '',
      args: [],
    );
  }

  /// `商城en`
  String get tabBarItemMarket {
    return Intl.message(
      '商城en',
      name: 'tabBarItemMarket',
      desc: '',
      args: [],
    );
  }

  /// `库存en`
  String get tabBarItemStock {
    return Intl.message(
      '库存en',
      name: 'tabBarItemStock',
      desc: '',
      args: [],
    );
  }

  /// `我的en`
  String get tabBarItemMine {
    return Intl.message(
      '我的en',
      name: 'tabBarItemMine',
      desc: '',
      args: [],
    );
  }

  /// `组件en`
  String get tabBarItemDemo {
    return Intl.message(
      '组件en',
      name: 'tabBarItemDemo',
      desc: '',
      args: [],
    );
  }

  /// `重新加载en`
  String get placeholderErrorBtn {
    return Intl.message(
      '重新加载en',
      name: 'placeholderErrorBtn',
      desc: '',
      args: [],
    );
  }

  /// `没网了，刷新试试en`
  String get placeholderErrorMsg {
    return Intl.message(
      '没网了，刷新试试en',
      name: 'placeholderErrorMsg',
      desc: '',
      args: [],
    );
  }

  /// `暂无内容en`
  String get placeholderNoDataMsg {
    return Intl.message(
      '暂无内容en',
      name: 'placeholderNoDataMsg',
      desc: '',
      args: [],
    );
  }

  /// `无效内容en`
  String get placeholderInvalidDataMsg {
    return Intl.message(
      '无效内容en',
      name: 'placeholderInvalidDataMsg',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageCurrent {
    return Intl.message(
      'English',
      name: 'languageCurrent',
      desc: '',
      args: [],
    );
  }

  /// `简体中文`
  String get languageChineseSimplified {
    return Intl.message(
      '简体中文',
      name: 'languageChineseSimplified',
      desc: '',
      args: [],
    );
  }

  /// `Chinese, Simplified`
  String get languageChineseSimplifiedDesc {
    return Intl.message(
      'Chinese, Simplified',
      name: 'languageChineseSimplifiedDesc',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglish {
    return Intl.message(
      'English',
      name: 'languageEnglish',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglishDesc {
    return Intl.message(
      'English',
      name: 'languageEnglishDesc',
      desc: '',
      args: [],
    );
  }

  /// `ภาษาไทย`
  String get languageThai {
    return Intl.message(
      'ภาษาไทย',
      name: 'languageThai',
      desc: '',
      args: [],
    );
  }

  /// `Thai`
  String get languageThaiDesc {
    return Intl.message(
      'Thai',
      name: 'languageThaiDesc',
      desc: '',
      args: [],
    );
  }

  /// `更改语言en`
  String get languageChangeTitle {
    return Intl.message(
      '更改语言en',
      name: 'languageChangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `更改为en{name}`
  String languageChangeDesc(Object name) {
    return Intl.message(
      '更改为en$name',
      name: 'languageChangeDesc',
      desc: '',
      args: [name],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'th'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
