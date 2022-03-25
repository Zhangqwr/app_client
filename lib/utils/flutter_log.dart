import 'dart:convert' as convert;

import 'package:cs2go_app/constants/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// 输出Log工具类
class Log {
  static late final Logger _logger = Logger(printer: SimplePrinter());

  static void info(Object msg, {String? tag}) {
    if (Constant.inProduction) {
      return;
    }
    _printTag(tag);
    _logger.i(msg);
  }

  static void d(Object msg, {String? tag}) {
    if (Constant.inProduction) {
      return;
    }
    _printTag(tag);
    _logger.d(msg);
  }

  static void e(Object msg, {String? tag}) {
    if (Constant.inProduction) {
      return;
    }
    _printTag(tag);
    _logger.e(msg);
  }

  static void json(String msg, {String? tag}) {
    if (Constant.inProduction) {
      return;
    }
    try {
      final dynamic data = convert.json.decode(msg);
      if (data is Map) {
        _printTag(tag);
        _printMap(data);
      } else if (data is List) {
        _printTag(tag);
        _printList(data);
      } else {
        Log.d(msg, tag: tag);
      }
    } catch (e) {
      Log.e(msg, tag: tag);
    }
  }

  static void _printTag(String? tag) {
    if (tag == null) {
      return;
    }
    debugPrint('------ $tag ------');
  }

  // https://github.com/Milad-Akarie/pretty_dio_logger
  static void _printMap(Map<dynamic, dynamic> data,
      {String? tag,
      int tabs = 1,
      bool isListItem = false,
      bool isLast = false}) {
    final bool isRoot = tabs == 1;
    final String initialIndent = _indent(tabs);
    tabs++;

    if (isRoot || isListItem) {
      Log.d('$initialIndent{', tag: tag);
    }

    data.keys.toList().asMap().forEach((index, dynamic key) {
      final bool isLast = index == data.length - 1;
      dynamic value = data[key];
      if (value is String) {
        value = '"$value"';
      }
      if (value is Map) {
        if (value.isEmpty) {
          Log.d('${_indent(tabs)} $key: $value${!isLast ? ',' : ''}', tag: tag);
        } else {
          Log.d('${_indent(tabs)} $key: {', tag: tag);
          _printMap(value, tabs: tabs);
        }
      } else if (value is List) {
        if (value.isEmpty) {
          Log.d('${_indent(tabs)} $key: ${value.toString()}', tag: tag);
        } else {
          Log.d('${_indent(tabs)} $key: [', tag: tag);
          _printList(value, tabs: tabs);
          Log.d('${_indent(tabs)} ]${isLast ? '' : ','}', tag: tag);
        }
      } else {
        final msg = value.toString().replaceAll('\n', '');
        Log.d('${_indent(tabs)} $key: $msg${!isLast ? ',' : ''}', tag: tag);
      }
    });

    Log.d('$initialIndent}${isListItem && !isLast ? ',' : ''}', tag: tag);
  }

  static void _printList(List<dynamic> list, {String? tag, int tabs = 1}) {
    list.asMap().forEach((i, dynamic e) {
      final bool isLast = i == list.length - 1;
      if (e is Map) {
        if (e.isEmpty) {
          Log.d('${_indent(tabs)}  $e${!isLast ? ',' : ''}', tag: tag);
        } else {
          _printMap(e, tabs: tabs + 1, isListItem: true, isLast: isLast);
        }
      } else {
        Log.d('${_indent(tabs + 2)} $e${isLast ? '' : ','}', tag: tag);
      }
    });
  }

  static String _indent([int tabCount = 1]) => '  ' * tabCount;
}
