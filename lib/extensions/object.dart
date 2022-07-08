import 'package:cs2go_app/generated/l10n.dart';
import 'package:dio/dio.dart';

extension ObjectExtension on Object {
  String asErrorString() {
    switch (runtimeType) {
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
      default:
        return S.current.unknownError;
    }
  }
}
