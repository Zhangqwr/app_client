import 'package:cs2go_app/pages/app_main/root_tabs_page.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:dio/dio.dart';

extension Checker on Response<dynamic> {
  /// 获取服务器返回码
  int get serverCode =>
      (data is Map<dynamic, dynamic>) ? data["code"] as int : data!.code as int;

  /// 获取服务器返回码
  String? serverMessage() {
    try {
      if (data is Map<dynamic, dynamic>) {
        return data["msg"] as String;
      }
      try {
        return data.msg as String;
      } catch (_) {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// 进行steam相关的统一错误检查。
  /// ❗️ 可能会弹窗，注意其他全屏弹窗的协调。
  /// 返回-1表示没有错误
  Future<dynamic> checkIfHaveSteamError() async {
    try {
      final code = this.serverCode;
      if (code != 0) {
        final checker = RequirementChecker.only(items: [
          RequirementItem.steamTradeLink,
          RequirementItem.steamInventoryPublic,
          RequirementItem.steamRegisterTime,
          RequirementItem.steamGuard,
        ]);
        final any = await checker.check(response: this);
        if (any != null) {
          return any.process(commonGlobalKey.currentContext!);
        }
      }
      return 0;
    } catch (_) {}
  }
}
