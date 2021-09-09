import 'package:app_client/openapi/openapi.dart';
import 'package:app_client/utils/device_utils.dart';


Openapi getOpenapi(){
	var baseUrl = "http://durian.test.vs-n.cn";
	if (Device.isWeb) {
		baseUrl = "http://local.vs-n.cn";
	}
	return Openapi( basePathOverride: baseUrl );
}

