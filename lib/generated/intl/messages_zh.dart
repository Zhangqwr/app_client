// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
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
  String get localeName => 'zh';

  static String m0(name) => "当前语言 ${name}";

  static String m1(name) => "更改为${name}";

  static String m2(param1, param2) => "${param1} , s ${param2}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "appName": MessageLookupByLibrary.simpleMessage("应用名称"),
        "currentLanguage": m0,
        "languageChangeDesc": m1,
        "languageChangeTitle": MessageLookupByLibrary.simpleMessage("更改语言"),
        "languageChineseSimplified":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageChineseSimplifiedDesc":
            MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageCurrent": MessageLookupByLibrary.simpleMessage("简体中文"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageEnglishDesc": MessageLookupByLibrary.simpleMessage("英语"),
        "languageThai": MessageLookupByLibrary.simpleMessage("ภาษาไทย"),
        "languageThaiDesc": MessageLookupByLibrary.simpleMessage("泰语"),
        "placeholderErrorBtn": MessageLookupByLibrary.simpleMessage("重新加载"),
        "placeholderErrorMsg": MessageLookupByLibrary.simpleMessage("没网了，刷新试试"),
        "placeholderInvalidDataMsg":
            MessageLookupByLibrary.simpleMessage("无效内容"),
        "placeholderNoDataMsg": MessageLookupByLibrary.simpleMessage("暂无内容"),
        "tabBarItemDemo": MessageLookupByLibrary.simpleMessage("组件"),
        "tabBarItemHome": MessageLookupByLibrary.simpleMessage("首页"),
        "tabBarItemMarket": MessageLookupByLibrary.simpleMessage("商城"),
        "tabBarItemMine": MessageLookupByLibrary.simpleMessage("我的"),
        "tabBarItemStock": MessageLookupByLibrary.simpleMessage("库存"),
        "testTwoParameters": m2
      };
}
