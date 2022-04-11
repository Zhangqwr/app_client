import 'package:cs2go_app/generated/l10n.dart';
import 'package:dio/dio.dart';

extension ObjectExtension on Object {
  String asErrorString() {
    switch (runtimeType) {
      case DioError:
        {
          String ret = "网络错误";
          final dioError = this as DioError;
          switch (dioError.type) {
            case DioErrorType.connectTimeout:
              ret += "（链接服务器超时）";
              break;
            case DioErrorType.sendTimeout:
              ret += "（链接服务器超时）";
              break;
            case DioErrorType.receiveTimeout:
              ret += "（链接服务器超时）";
              break;
            case DioErrorType.response:
              return "服务器无响应";
            case DioErrorType.cancel:
              return "请求已取消";
            case DioErrorType.other:
              break;
          }
          return ret;
        }
      default:
        return S.current.unknownError;
    }
  }
}
