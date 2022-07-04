import 'package:cs2go_app/provider/current_locale.dart';
import 'package:dio/dio.dart';

class LanguageInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final local = currentLocale.value;
      if (local != null) {
        var languageCode = local.languageCode;
        if (languageCode == 'th') {
          languageCode = 'thai';
        }
        if (languageCode.isNotEmpty) {
          options.headers['Accept-Language'] = languageCode;
        }
      }
    } catch (_) {}
    super.onRequest(options, handler);
  }
}
