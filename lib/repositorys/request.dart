import 'dart:convert' as convert;

import 'package:guard/utils/device_utils.dart';

import 'src/requests.dart';

class Request {
  static String _getHost() {
    var host = 'local.vs-n.cn';
    var prefix = 'http://';
    if (!Device.isWeb) {
      host = 'www.vs-n.cn';
      prefix = 'https://';
    }
    return host;
  }

  static String _getPrefix() {
    var prefix = 'http://';
    if (!Device.isWeb) {
      prefix = 'https://';
    }
    return prefix;
  }

  static Future post(String uri, {Map<String, dynamic>? params}) async {
    var response =
        await Requests.post(_getPrefix() + _getHost() + uri, json: params);
    return convert.jsonDecode(response.content()) as Map<String, dynamic>;
  }

  static Future get(String uri, {Map<String, dynamic>? params}) async {
    var response = await Requests.get(_getPrefix() + _getHost() + uri,
        queryParameters: params);
    return convert.jsonDecode(response.content()) as Map<String, dynamic>;
  }
}
