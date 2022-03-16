import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/login_expired_interceptor.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:openapi/openapi.dart';

import '../main.dart';

Openapi getOpenapi() {
  return Openapi(
      basePathOverride:
          d.Device.isWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
      interceptors: [loginExpiredInterceptor, cookieManager]);
}
