import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/app_router.dart';
import 'package:dio/dio.dart';

class LoginExpiredInterceptor extends Interceptor {
  bool processing = false;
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
      processing = true;
      final ret = await defaultUserModel.logout();
      if (ret) {
        appRouter.popUntilRoot();
      }
      processing = false;
    }
    super.onError(err, handler);
  }
}

late final LoginExpiredInterceptor loginExpiredInterceptor =
    LoginExpiredInterceptor();
