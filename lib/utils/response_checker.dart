import 'package:dio/dio.dart';

extension Checker on Response<dynamic> {
  bool get isSuccess {
    int code = statusCode ?? 0;
    return code >= 200 && code < 300;
  }
}
