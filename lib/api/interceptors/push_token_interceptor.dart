import 'package:cs2go_app/provider/global.p.dart';
import 'package:dio/dio.dart';

class PushTokenInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    {
      try {
        if (defaultGlobalStore.pushToken != null) {
          options.headers['Push-Token'] = defaultGlobalStore.pushToken!;
        }
      } catch (_) {}
      super.onRequest(options, handler);
    }
  }
}
