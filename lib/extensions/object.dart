import 'package:built_value/built_value.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:dio/dio.dart';

extension ObjectExtension on Object {
  /// 获取错误对象对应的错误描述。支持格式：
  /// 1. Response<dynamic>，网络请求响应错误。会展示其中的data.msg
  /// 2. Object，是上一种错误的响应数据，直接展示this.msg
  /// 3. DioError http错误。如链接超时、响应超时、服务器错误等
  String asErrorString() {
    switch (runtimeType) {

      /// 错误响应
      case Response:
        final r = this as Response<dynamic>;
        if (r.data != null) {
          try {
            final ret = r.data.msg as String;
            return ret;
          } catch (_) {
            return S.current.unknownError;
          }
        }
        return S.current.unknownError;

      /// 网络框架异常
      case DioError:
        {
          String ret = S.current.networkError;
          final dioError = this as DioError;
          switch (dioError.type) {
            case DioErrorType.connectTimeout:
            case DioErrorType.sendTimeout:
            case DioErrorType.receiveTimeout:
              ret += "（${S.current.connectServerTimeout}）";
              break;
            case DioErrorType.response:
              if (dioError.response?.statusCode == 404) {
                return S.current.dataNotFound;
              }
              return S.current.serverNoResponse;
            case DioErrorType.cancel:
              return S.current.requestCancelled;
            case DioErrorType.other:
              break;
          }
          return ret;
        }
      case BuiltValueNullFieldError:
        return this.toString();

      /// 默认情况，尝试处理服务器响应数据 { code: xxx, msg: xxx }。是Response的data
      default:
        try {
          return (this as dynamic).msg as String;
        } catch (e) {
          return S.current.unknownError;
        }
    }
  }

  /// 判断该错误是不是404.
  /// 包含 http 404，以及 { code: 404, ... }
  bool is404() {
    switch (runtimeType) {

      /// 错误响应
      case Response:
        final r = this as Response<dynamic>;
        if (r.statusCode == 404) {
          return true;
        }
        if (r.data != null) {
          try {
            return (r.data.code as int) == 404;
          } catch (_) {
            return false;
          }
        }
        return false;

      /// 网络框架异常
      case DioError:
        return (this as DioError).response?.statusCode == 404;
      default:
        return false;
    }
  }
}
