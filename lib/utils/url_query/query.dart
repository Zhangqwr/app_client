import 'dart:io';

import 'package:cs2go_app/utils/local_storage.dart';

/// 处理进入app的url参数相关逻辑
class URLQueryWorker {
  /// 从指定的url存储对应的query参数
  static saveFromURL(String urlString) {
    final url = Uri.parse(urlString);
    if (url.queryParameters.isEmpty) {
      return;
    }
    url.queryParameters.keys
        .where(
          (e) =>
              url.queryParameters[e] != null &&
              url.queryParameters[e]!.isNotEmpty,
        )
        .map((e) => _getCookieFrom(e, url.queryParameters[e]!))
        .forEach(_save);
  }

  static Future<String?> getByKey(String key,
      {bool cleanIfExpired = true}) async {
    final _key = _formatKey(key);
    final item = (await LocalStorage.get(_key)) as String?;
    if (item == null) {
      return null;
    }
    final cookie = Cookie.fromSetCookieValue(item);

    /// 过期清理
    if (cleanIfExpired &&
        cookie.expires != null &&
        DateTime.now().isAfter(cookie.expires!)) {
      LocalStorage.remove(_key);
      return null;
    }
    return cookie.value;
  }

  static Future<String?> getInviteCode() {
    return getByKey("invite_code");
  }

  static Future<String?> getKeyword() {
    return getByKey("keyword");
  }

  static Cookie _getCookieFrom(String key, String value) {
    return Cookie(key, value)..expires = DateTime.now().add(Duration(hours: 1));
  }

  static _save(Cookie cookie) {
    final key = _formatKey(cookie.name);
    LocalStorage.save(key, cookie.toString());
  }

  static String _formatKey(String key) {
    return "__${key}__";
  }
}
