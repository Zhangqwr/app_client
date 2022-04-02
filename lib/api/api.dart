import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/login_expired_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:openapi/openapi.dart';

import '../main.dart';

class BaseNetWork {
  // 工厂模式
  factory BaseNetWork() => _getInstance();

  static BaseNetWork get instance => _getInstance();
  static BaseNetWork? _instance;

  // 普通的api加载对象
  late Openapi openapi;

  // 延长加载时间的api加载对象
  late Openapi openapiLongTime;

  BaseNetWork._internal() {
    openapi = Openapi(
        basePathOverride:
        kIsWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
        interceptors: [loginExpiredInterceptor, cookieManager]);
    openapiLongTime = Openapi(
        dio: Dio(BaseOptions(
          baseUrl: kIsWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
          connectTimeout: 10000,
          receiveTimeout: 10000,
        )),
        interceptors: [loginExpiredInterceptor, cookieManager]);
  }

  static BaseNetWork _getInstance() {
    _instance ??= BaseNetWork._internal();
    return _instance!;
  }
}
