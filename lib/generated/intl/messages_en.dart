// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(name) => "language ${name}";

  static String m1(name) => "更改为en${name}";

  static String m2(param1, param2) => "${param1} , s ${param2}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "appName": MessageLookupByLibrary.simpleMessage("appName"),
        "currentLanguage": m0,
        "languageChangeDesc": m1,
        "languageChangeTitle": MessageLookupByLibrary.simpleMessage("更改语言en"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("Chinese, Simplified"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("English"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("Thai"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("重新加载en"),
        "placeholderErrorMsg":
            MessageLookupByLibrary.simpleMessage("没网了，刷新试试en"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("无效内容en"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("暂无内容en"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件en"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("首页en"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("商城en"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("我的en"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("库存en"),
        "testTwoParameters": m2
      };
}
