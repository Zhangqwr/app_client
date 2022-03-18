import 'dart:io';

import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Steam 相关工具函数
abstract class SteamUtils {
  static const String steamCookies = 'steam_cookies';

  /// 通过steam的图片hash构建完整的图片链接
  static String buildImage({required String withToken}) {
    if (withToken.startsWith("https://") || withToken.startsWith("http://")) {
      return withToken;
    }
    if (withToken != "" && withToken != "null") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }

  static String buildImage2({required String? withToken}) {
    if (withToken != null &&
        (withToken.startsWith("http://") || withToken.startsWith("https://"))) {
      return withToken;
    }
    if (withToken != null && withToken != "") {
      return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
    }
    return "";
  }

  /// 清除本地steam cookie及webviewcookie
  static void clearSteamCookies() {
    SpUtil.remove(steamCookies);
  }

  /// 保存steam登陆过程中的cookie
  static setSteamCookies(List<Cookie> cookies) async {
    List<Map<String, String>> cookiesStr = [];
    for (int i = 0; i < cookies.length; i++) {
      Map<String, String> m = <String, String>{
        "name": cookies[i].name,
        "value": cookies[i].value,
        "domain": cookies[i].domain ?? "",
        "path": cookies[i].path ?? "",
      };
      cookiesStr.add(m);
    }
    bool? t = await SpUtil.putObjectList(steamCookies, cookiesStr);
    toastInfo("保存steam cookies,长度:" +
        cookiesStr.length.toString() +
        ",是否成功:" +
        t.toString());
  }

  /// 获取之前保存的steam cookie
  static List<WebViewCookie> getSteamCookies() {
    var t = SpUtil.getObjectList(steamCookies);
    List<WebViewCookie> c = [];

    if (t != null) {
      for (int i = 0; i < t.length; i++) {
        var a = t[i];
        WebViewCookie tc = WebViewCookie(
            name: a["name"].toString(),
            value: a["value"].toString(),
            domain: a["domain"].toString());
        c.add(tc);
      }
    }
    // toastInfo("获取steam cookies是否成功，cookies长度:"+(c.length.toString()));
    return c;
  }

  /// 获取假steam cookie以进入重新登录界面
  static List<WebViewCookie> getFakedSteamCookies() {
    var t = SpUtil.getObjectList(steamCookies);
    List<WebViewCookie> c = [];

    if (t != null) {
      for (int i = 0; i < t.length; i++) {
        var a = t[i];
        if (a["name"].toString() != "steamLoginSecure") {
          WebViewCookie tc = WebViewCookie(
              name: a["name"].toString(),
              value: a["value"].toString(),
              domain: a["domain"].toString());
          c.add(tc);
        }
      }
    }
    //
    // WebViewCookie tc = const WebViewCookie(
    //     name: "sessionid",
    //     value: "",
    //     domain: "steamcommunity.com");
    // c.add(tc);
    WebViewCookie tc = const WebViewCookie(
        name: "steamLoginSecure", value: "", domain: "steamcommunity.com");
    c.add(tc);
    // toastInfo("获取steam cookies是否成功，cookies长度:"+(c.length.toString()));
    return c;
  }

  /// 计算上架销售产生的手续费
  static double calcSellFee(List<double> prices) {
    final total = NumUtil.getNumByValueDouble(
            prices.reduce((value, element) => value + element) * 0.025, 2)!
        .toDouble();
    return total > 0 ? total : 0.01;
  }

  /// 计算上架销售后可以获得的收益
  static double calcSellEarnings(List<double> prices) {
    final total = prices.reduce((value, element) => value + element);
    final fee = calcSellFee(prices);
    return NumUtil.getNumByValueDouble(total - fee, 2)!.toDouble();
  }
}
