import 'package:cs2go_app/generated/l10n.dart';
import 'package:dio/dio.dart';

extension ObjectExtension on Object {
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
      case Object:
        try {
          return (this as dynamic).msg as String;
        } catch (e) {
          return S.current.unknownError;
        }
      default:
        return S.current.unknownError;
    }
  }
}
