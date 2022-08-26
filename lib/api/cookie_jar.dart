import 'dart:html';
import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/packages/cookie_storage/local_storage.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class MyCookie {
  static PersistCookieJar? _cookieJar;
  // static PersistCookieJar get cookieJar => _cookieJar!;

  static Future<void> initialize() async {
    if (_cookieJar != null) {
      return;
    }

    final storage = await _getCookieStorage();

    /// jar
    _cookieJar = PersistCookieJar(storage: storage);
    return;
  }

  /// 获取管理cookie的请求拦截器
  static CookieManager cookieInterceptor() {
    return CookieManager(MyCookie._cookieJar!);
  }

  /// 获取授权的token
  static Future<Cookie?> authorizationCookie() async {
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    var apiCookies = await MyCookie._cookieJar!.loadForRequest(apiDomain);
    try {
      return apiCookies
          .firstWhere((element) => element.name == "Authorization");
    } catch (_) {
      return null;
    }
  }

  /// 保存登陆的token
  static saveAuthorizationCookie(String token) {
    Uri uri = Uri.parse(kIsWeb ? window.location.href : ApiConfig.baseURL);
    final cookie = Cookie("Authorization", token)
      ..domain = uri.host
      ..maxAge = 24 * 60 * 60 * 7;
    setCookies([cookie], forUri: uri.toString());
  }

  /// 移除授权token
  static Future<void> removeAuthorizationCookie() async {
    final apiDomain = Uri.parse(ApiConfig.baseURL);
    return MyCookie._cookieJar!.delete(apiDomain);
  }

  /// 存储cookie到指定域名
  static Future<void> setCookies(List<Cookie> cookies,
      {required String forUri}) {
    return _cookieJar!.saveFromResponse(Uri.parse(forUri), cookies);
  }

  /// 获取指定域名下的cookie
  static Future<List<Cookie>> cookiesForDomain(String domain) async {
    return _cookieJar!.loadForRequest(Uri.parse(domain));
  }

  /// 生成存储cookie的存储
  static Future<Storage> _getCookieStorage() async {
    if (kIsWeb) {
      return LocalStorage();
    }

    Directory appDocDir = await getApplicationDocumentsDirectory();
    String path = '${appDocDir.path}/.cookies/';
    return FileStorage(path);
  }
}
