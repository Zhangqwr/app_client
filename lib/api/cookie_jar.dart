import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:path_provider/path_provider.dart';

class MyCookie {
  static PersistCookieJar? _cookieJar;
  static PersistCookieJar get cookieJar => _cookieJar!;

  static Future<void> initialize() async {
    if (_cookieJar != null) {
      return;
    }

    /// path
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String path = '${appDocDir.path}/.cookies/';

    /// jar
    _cookieJar = PersistCookieJar(storage: FileStorage(path));
    return;
  }

  /// 获取授权的token
  static Future<Cookie?> authorizationCookie() async {
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    var apiCookies = await MyCookie.cookieJar.loadForRequest(apiDomain);
    try {
      return apiCookies
          .firstWhere((element) => element.name == "Authorization");
    } catch (_) {
      return null;
    }
  }

  /// 移除授权token
  static Future<void> removeAuthorizationCookie() async {
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    return MyCookie.cookieJar.delete(apiDomain);
  }
}
