import 'package:dio/dio.dart';

extension Checker on Response<dynamic> {
  /// 获取服务器返回码
  int get serverCode => data!.code as int;
}
