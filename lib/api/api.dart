import 'package:app_client/utils/device_utils.dart';
import 'package:chopper/chopper.dart' as chopper;
import 'openapi.swagger.dart';

Openapi getService(){
	var baseUrl = "http://durian.test.vs-n.cn/";
	if (Device.isWeb) {
		baseUrl = "http://local.vs-n.cn/";
	}
	return 	Openapi.create( chopper.ChopperClient(baseUrl: baseUrl) );
}

