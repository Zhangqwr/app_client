import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:dio/dio.dart';

/// 必须先初始化 MyCookie.initialize()
final Interceptor cookieInterceptor = MyCookie.cookieInterceptor();
