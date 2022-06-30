import 'package:cs2go_app/provider/global.p.dart';
import 'package:dio/dio.dart';

final List<String> whiteList = ["/api/me/message/unread/count"];

class PushTokenInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    {
      try {
        if (defaultGlobalStore.pushToken != null &&
            whiteList.contains(options.uri.path)) {
          options.headers['fcm_token'] = defaultGlobalStore.pushToken!;
        }
      } catch (_) {}
      super.onRequest(options, handler);
    }
  }
}
