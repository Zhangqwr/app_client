import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';

/// 必须先初始化 MyCookie.initialize()
late final Interceptor cookieInterceptor = CookieManager(MyCookie.cookieJar);
