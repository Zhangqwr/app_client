import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';

class LoginExpiredInterceptor extends Interceptor {
  bool processing = false;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      // 接口赋值语言字段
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
      // 添加版本号
      if (defaultGlobalStore.packageInfo != null) {
        options.headers['ver'] = defaultGlobalStore.packageInfo!.version +
            "." +
            defaultGlobalStore.packageInfo!.buildNumber;
      }
    } catch (_) {}
    super.onRequest(options, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (!processing && err.response?.statusCode == 403) {
      String? context = err.response?.data.toString();
      if (context != null && context.contains("forbidden")) {
        processing = true;
        try {
          final ret = await defaultUserModel.logout();
          if (ret) {
            appRouter.replaceAll([
              const RootTabsPageRoute(),
              LoginRoute(),
            ]);
            toastInfo(S.current.loginFailureReminder);
          }
          processing = false;
        } catch (_) {
          processing = false;
        }
      }
    }
    super.onError(err, handler);
  }
}

final LoginExpiredInterceptor loginExpiredInterceptor =
    LoginExpiredInterceptor();
