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
}
