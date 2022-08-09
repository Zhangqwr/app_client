import 'dart:io';

import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/interceptors/app_version_interceptor.dart';
import 'package:cs2go_app/api/interceptors/cookie_interceptor.dart';
import 'package:cs2go_app/api/interceptors/dialog_interceptor.dart';
import 'package:cs2go_app/api/interceptors/language_interceptor.dart';
import 'package:cs2go_app/api/interceptors/login_expired_interceptor.dart';
import 'package:cs2go_app/api/interceptors/push_token_interceptor.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:openapi/openapi.dart';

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
    openapi = _buildOpenapi(connectTimeout: 5000, receiveTimeout: 5000);
    openapiLongTime =
        _buildOpenapi(connectTimeout: 10000, receiveTimeout: 10000);
  }

  static Openapi _buildOpenapi({int? connectTimeout, int? receiveTimeout}) {
    final dio = Dio(BaseOptions(
      baseUrl: kIsWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
    ));
    if (Env.envConfig.isDebugMode) {
      (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
          (HttpClient dioClient) {
        dioClient.badCertificateCallback =
            ((X509Certificate cert, String host, int port) => true);
        return dioClient;
      };
    }
    return Openapi(
      dio: dio,
      interceptors: [
        loginExpiredInterceptor,
        cookieInterceptor,
        dialogInterceptor,
        AppVersionInterceptor(),
        LanguageInterceptor(),
        PushTokenInterceptor(),
        // if (Env.envConfig.appMode == "debug")
        //   LogInterceptor(
        //     logPrint: Log.d,
        //     requestHeader: false,
        //     requestBody: false,
        //     responseBody: true,
        //     responseHeader: false,
        //     error: false,
        //   ),
      ],
    );
  }

  static BaseNetWork _getInstance() {
    _instance ??= BaseNetWork._internal();
    return _instance!;
  }
}
