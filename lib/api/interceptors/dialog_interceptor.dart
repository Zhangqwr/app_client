import 'package:cs2go_app/pages/app_main/root_tabs_page.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:dio/dio.dart';

/// 全局的弹窗处理，在此处处理过多，其他接口无需再次处理
class DialogInterceptor extends Interceptor {
  @override
  void onResponse(
      Response<dynamic> response, ResponseInterceptorHandler handler) {
    try {
      final code = response.serverCode;
      if (code != 0) {
        final checker = RequirementChecker.only(items: [
          RequirementItem.steamTradeLink,
          RequirementItem.steamInventoryPublic,
          RequirementItem.steamRegisterTime
        ]);
        checker.check(response: response).then((any) {
          if (any != null) {
            any.process(commonGlobalKey.currentContext!);
          }
        });
      }
    } catch (_) {}
    super.onResponse(response, handler);
  }
}

final dialogInterceptor = DialogInterceptor();
