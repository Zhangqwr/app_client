// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a th locale. All the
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
  String get localeName => 'th';

  static String m0(name) => "语言 ${name}";

  static String m1(name) => "更改为th${name}";

  static String m2(param1, param2) => "${param1} , s ${param2}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "appName": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "currentLanguage": m0,
        "languageChangeDesc": m1,
        "languageChangeTitle": MessageLookupByLibrary.simpleMessage("更改语言th"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("จีนตัวย่อ"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("อังกฤษ"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("重新加载th"),
        "placeholderErrorMsg":
            MessageLookupByLibrary.simpleMessage("没网了，刷新试试th"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("无效内容th"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("暂无内容th"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件th"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("首页th"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("商城th"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("我的th"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("库存th"),
        "testTwoParameters": m2
      };
}
