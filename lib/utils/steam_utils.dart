import 'dart:io';

import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Steam 相关工具函数
abstract class SteamUtils {
  static const String steamCookies = 'steam_cookies';

  static String buildImage({required String withToken}) {
    if (withToken != "" && withToken != "null") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }

  static String buildImage2({required String? withToken}) {
    if (withToken != null && withToken != "") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }

  static setSteamCookies(List<Cookie> cookies){
    List<Map<String,String>> cookiesStr = [];
    for(int i = 0; i<cookies.length;i++){
      Map<String,String> m = <String,String>{
        "name":cookies[i].name,
        "value":cookies[i].value,
        "domain":cookies[i].domain??"",
        "path":cookies[i].path??"",
      };
      cookiesStr.add(m);
    }
    SpUtil.putObjectList(steamCookies, cookiesStr);
  }

  static List<WebViewCookie> getSteamCookies(){

    var t = SpUtil.getObjectList(steamCookies);
    List<WebViewCookie> c = [];

    if(t!=null){
      for(int i=0;i<t.length;i++){
        var a = t[i];
        WebViewCookie tc = WebViewCookie(name:a["name"].toString(),value:a["value"].toString(),domain:a["domain"].toString());

        c.add(tc);
      }
    }
    return c;
  }
}
