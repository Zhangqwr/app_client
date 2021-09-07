import 'package:chopper/chopper.dart';
import 'package:chopper/chopper.dart' as chopper;
import 'openapi.swagger.dart'

Openapi GetService(){
	return 	Openapi.create( chopper.ChopperClient(baseUrl: 'http://192.168.16.94') );
}

