import 'dart:io';

import 'package:app_client/utils/device_utils.dart' as d;
import 'package:openapi/openapi.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sp_util/sp_util.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart';

Openapi getOpenapi(){
	var baseUrl = "http://durian.test.vs-n.cn";
	if (d.Device.isWeb) {
		baseUrl = "http://local.vs-n.cn";
	}


	return Openapi( basePathOverride: baseUrl,interceptors: [cookieManager] );
}

