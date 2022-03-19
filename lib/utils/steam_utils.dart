import 'dart:convert';
import 'dart:io';

import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:dio/dio.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../widgets/toast.dart';

/// Steam 相关class
class SteamAsset {
  /// 道具所属游戏编号，默认csgo
  int appid = 730;

  /// 数量 默认1
  int amount = 1;

  /// 库存id
  String assetid = "";

  /// 上下文id，默认2
  String contextid = "2";

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = <String, dynamic>{
      "appid": this.appid,
      "amount": this.amount,
      "assetid": this.assetid,
      "contextid": this.contextid
    };
    return map;
  }
}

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

  /// 发送报价并更新order中tradeofferid
  static Future<bool> sendSteamTradeOffer(
      String themTradeOfferUrl,
      String themSteamId,
      List<SteamAsset> meAssets,
      List<SteamAsset> themAssets) async {
    String baseUrl = 'https://steamcommunity.com';
    String url = baseUrl + '/tradeoffer/new/send';
    String sessionId = "";
    String cookiesStr = "";

    List<WebViewCookie>? cookies = SteamUtils.getSteamCookies();
    for (int i = 0; i < cookies.length; i++) {
      var a = cookies[i];
      if (a.name == "sessionid") {
        sessionId = a.value;
      }
      cookiesStr += a.name + "=" + a.value + ";";
    }

    Uri u = Uri.parse(themTradeOfferUrl);
    String token = u.queryParameters['token']!;
    String tradeOfferCreateParams =
        "{'trade_offer_access_token': " + token + "}";
    String message = "cs2go发起交易";

    /// 1. 拼接header
    Map<String, dynamic> headers = <String, dynamic>{
      'Referer': themTradeOfferUrl,
      'Origin': baseUrl,
      'User-Agent':
          'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_0_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/87.0.4280.67 Safari/537.36',
      'Accept-Language': 'zh-CN,zh;q=0.9,en;q=0.8,zh-TW;q=0.7',
      'Accept-Encoding': '',
      'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
      'Cookie': cookiesStr
    };

    /// 2. 拼接data
    Map<String, dynamic> tradeOffer = <String, dynamic>{
      "newversion": true,
      "version": 2,
      "me": <String, dynamic>{
        "assets": meAssets,
        "currency": [],
        "ready": false
      },
      "them": <String, dynamic>{
        "assets": themAssets,
        "currency": [],
        "ready": false
      },
    };
    FormData formData = FormData.fromMap({
      "sessionid": sessionId,
      "serverid": 1,
      "partner": themSteamId,
      "tradeoffermessage": message,
      "json_tradeoffer": json.encode(tradeOffer),
      "trade_offer_create_params": tradeOfferCreateParams,
      "captcha": '',
    });

    ///创建Dio

    Dio dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      headers: headers,
      contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
      connectTimeout: 10000,
      receiveTimeout: 10000,
    ));

    ///发送 FormData:
    ///发起 post 请求 如这里的注册用户信息
    Response<dynamic> response = await dio.post(url, data: formData);
    String result = response.data.toString();
    Flog("result:" + result);

    /// TODO: 错误处理及成功处理
    /// 结果中含strError，报错; 含tradeofferid上传并更新状态;其他：报异常，进入cookie及交易链接有效性验证环节
    if (result.contains("strError")) {
      Map<String, dynamic> resp = json.decode(result) as Map<String, dynamic>;
      toastInfo(resp["strError"].toString());
      return false;
    } else if (result.contains("tradeofferid")) {
      /// TODO: 上传tradeofferid及更新order状态
      toastInfo("报价发送成功");
      return true;
    } else {
      /// TODO：其他：报异常，进入cookie及交易链接有效性验证环节
      toastInfo("报价失败");
      return false;
    }
  }
}
