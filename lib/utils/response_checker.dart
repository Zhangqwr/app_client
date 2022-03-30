import 'package:dio/dio.dart';

extension Checker on Response<dynamic> {
  bool get isSuccess {
    int code = statusCode ?? 0;
    return code >= 200 && code < 300;
  }

  /// 获取服务器返回码
  int get serverCode => data!.code as int;
}
