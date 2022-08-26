import 'dart:html';

import 'package:cookie_jar/cookie_jar.dart';

class DocumentCookieStorage implements Storage {
  @override
  Future<void> delete(String key) async {
    window.document.cookie;
    window.cookieStore?.getAll();
  }

  @override
  Future<void> deleteAll(List<String> keys) async {
    window.document.cookie = null;
  }

  @override
  Future<void> init(bool persistSession, bool ignoreExpires) async {
    // TODO: implement init
    throw UnimplementedError();
  }

  @override
  Future<String?> read(String key) async {
    // TODO: implement read
    throw UnimplementedError();
  }

  @override
  Future<void> write(String key, String value) async {
    // TODO: implement write
    throw UnimplementedError();
  }
}
