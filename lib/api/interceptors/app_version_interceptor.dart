import 'dart:convert';

import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/utils/device_utils.dart';
import 'package:cs2go_app/utils/uuid.dart';
import 'package:dio/dio.dart';

class AppVersionInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (defaultGlobalStore.packageInfo != null) {
        final verMap = {
          'ver': defaultGlobalStore.packageInfo!.version,
          'build': defaultGlobalStore.packageInfo!.buildNumber,
          'device_id': UUID.forDevice(),
        };
        if (Device.isIOS) {
          verMap['plat'] = 'ios';
        } else if (Device.isAndroid) {
          verMap['plat'] = 'android';
        }
        final jsonString = jsonEncode(verMap);
        options.headers['ver'] = jsonString;
      }
    } catch (_) {}
    super.onRequest(options, handler);
  }
}
