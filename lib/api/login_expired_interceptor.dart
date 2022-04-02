import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';

class LoginExpiredInterceptor extends Interceptor {
  bool processing = false;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: implement onRequest
    super.onRequest(options, handler);

    if (!Constant.inProduction) {
      String url = '请求地址：' + options.baseUrl + options.path;
      if (options.queryParameters.keys.isNotEmpty) {
        url += '?';
        final map = options.queryParameters;

        for (var key in map.keys) {
          var value = map[key].toString();
          url = url + key + '=' + value + '&';
        }
      }
      Log.d(url);
    }
  }

  // @override
  // void onResponse(
  //     Response<dynamic> response, ResponseInterceptorHandler handler) async {
  //   if (!processing && response.statusCode == 403) {
  //     processing = true;
  //     final ret = await defaultUserModel.logout();
  //     if (ret) {
  //       appRouter.popUntilRoot();
  //     }
  //     processing = false;
  //   }
  //   handler.next(response);
  // }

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
              AppMainRoute(),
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

late final LoginExpiredInterceptor loginExpiredInterceptor =
    LoginExpiredInterceptor();
