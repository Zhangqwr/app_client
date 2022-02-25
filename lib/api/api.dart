import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:openapi/openapi.dart';

import '../main.dart';

Openapi getOpenapi() {
  var baseUrl = "https://durian.test.vs-n.cn";
  if (d.Device.isWeb) {
    baseUrl = "http://local.vs-n.cn";
  }

  return Openapi(basePathOverride: baseUrl, interceptors: [cookieManager]);
}
