import 'package:dio/dio.dart';

extension Checker on Response {
  bool get isSuccess {
    int code = statusCode ?? 0;
    return code >= 200 && code < 300;
  }
}
