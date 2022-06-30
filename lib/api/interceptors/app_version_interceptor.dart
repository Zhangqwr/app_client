import 'package:cs2go_app/provider/global.p.dart';
import 'package:dio/dio.dart';

class AppVersionInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (defaultGlobalStore.packageInfo != null) {
        options.headers['ver'] = defaultGlobalStore.packageInfo!.version +
            "." +
            defaultGlobalStore.packageInfo!.buildNumber;
      }
    } catch (_) {}
    super.onRequest(options, handler);
  }
}
