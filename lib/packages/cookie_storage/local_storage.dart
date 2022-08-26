import 'dart:html';

import 'package:cookie_jar/cookie_jar.dart';

/// Save cookies in  html local storage

class LocalStorage implements Storage {
  @override
  Future<void> init(bool persistSession, bool ignoreExpires) async {
    return;
  }

  @override
  Future<void> delete(String key) async {
    window.localStorage.remove(key);
  }

  @override
  Future<void> deleteAll(List<String> keys) async {
    window.localStorage.removeWhere((key, value) => true);
  }

  @override
  Future<String?> read(String key) async {
    return window.localStorage[key];
  }

  @override
  Future<void> write(String key, String value) async {
    window.localStorage.addAll({key: value});
  }
}
