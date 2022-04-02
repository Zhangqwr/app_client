import 'package:cs2go_app/generated/l10n.dart';
import 'package:dio/dio.dart';

extension ObjectExtension on Object {
  String asErrorString() {
    switch (runtimeType) {
      case DioError:
        {
          String ret = "网络错误。";
          final dioError = this as DioError;
          switch (dioError.type) {
            case DioErrorType.connectTimeout:
              ret += "（connectTimeout）";
              break;
            case DioErrorType.sendTimeout:
              ret += "（sendTimeout）";
              break;
            case DioErrorType.receiveTimeout:
              ret += "（receiveTimeout）";
              break;
            case DioErrorType.response:
              ret += "（response）";
              break;
            case DioErrorType.cancel:
              ret += "（cancel）";
              break;
            case DioErrorType.other:
              ret += "（${dioError.error.toString()}）";
              break;
          }
          return ret;
        }
      default:
        return S.current.unknownError;
    }
  }
}
