import 'dart:convert';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:intl/intl.dart';
import 'package:cs2go_app/api/api.dart';

import '../widgets/toast.dart';

/// Steam 相关class
class SteamAsset {
  /// 道具所属游戏编号，默认csgo
  int appId = 730;

  /// 数量 默认1
  int amount = 1;

  /// 库存id
  String assetId = "";

  /// 上下文id，默认2
  String contextId = "2";

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = <String, dynamic>{
      "appid": appId,
      "amount": amount,
      "assetid": assetId,
      "contextid": contextId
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
    await SpUtil.putObjectList(steamCookies, cookiesStr);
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

  /// 前往steam登陆界面
  static void gotoSteamLogin(BuildContext context) {
    String title = "STEAM";
    var cookieManager = CookieManager();
    cookieManager.clearCookies();
    NavigatorUtils.push(
      context,
      WebViewPageRoute(
          title: title,
          url: SteamLink.steamWebLogin,
          token: null,
          initialCookies: getSteamCookies()),
    );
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

    String datetime = DateTime.now().millisecondsSinceEpoch.toString();
    String cookiesServer =
        "sessionid=f2634c7cbc3265a466eed61b; steamCountry=US%7C24ec281811bd5d9ecb56b2c272b9de36; _ga=GA1.2.420604664.1648116843; _gid=GA1.2.650745566.1648116843; strResponsiveViewPrefs=touch; steamLoginSecure=76561198260390578%7C%7C30422E8ED0591F207AF4D3554C9AA4BBDCF89D32; steamMachineAuth76561198260390578=42542A3B81C414590AF7FD50F7175C6AF69F72BC; browserid=2390855324126387283; sessionidSecureOpenIDNonce=14852b2a99b501fb22b30215; webTradeEligibility=%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A" +
            datetime.substring(0, datetime.length - 3) +
            "%7D; Steam_Language=schinese; tsTradeOffersLastRead=1647681349; steamRememberLogin=76561198260390578%7C%7Cf25119b2636624ee4f7df832f1581b47;";
    // String cookiesServer = "sessionid=f2634c7cbc3265a466eed61b; steamCountry=US%7C24ec281811bd5d9ecb56b2c272b9de36; _ga=GA1.2.420604664.1648116843; _gid=GA1.2.650745566.1648116843; strResponsiveViewPrefs=touch; steamLoginSecure=76561198260390578%7C%7C30422E8ED0591F207AF4D3554C9AA4BBDCF89D32; steamMachineAuth76561198260390578=42542A3B81C414590AF7FD50F7175C6AF69F72BC; browserid=2390855324126387283; sessionidSecureOpenIDNonce=14852b2a99b501fb22b30215; webTradeEligibility=%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A"+datetime.substring(0,datetime.length-3)+"%7D; Steam_Language=schinese; tsTradeOffersLastRead=1647681349; steamRememberLogin=76561198260390578%7C%7Cf25119b2636624ee4f7df832f1581b47;";

    List<WebViewCookie>? cookies = SteamUtils.getSteamCookies();
    bool hasTutorial = false;
    for (int i = 0; i < cookies.length; i++) {
      var a = cookies[i];
      if (a.name == "sessionid") {
        sessionId = a.value;
      } else if (a.name == "bCompletedTradeOfferTutorial") {
        hasTutorial = true;
      }
      if (a.name == "webTradeEligibility") {
        String temp =
            "%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A" +
                datetime.substring(0, datetime.length - 3) +
                "%7D";
        if (!cookiesStr.contains(a.name + "=")) {
          cookiesStr += a.name + "=" + temp + ";";
        }
      } else {
        if (!cookiesStr.contains(a.name + "=")) {
          cookiesStr += a.name + "=" + a.value + ";";
        }
      }
    }
    if (!hasTutorial) {
      cookiesStr += "bCompletedTradeOfferTutorial=true;";
    }
    if (true) {
      cookiesStr +=
          "strTradeLastInventoryContext=730_2;strInventoryLastContext=730_2;timezoneOffset=28800,0;";
    }

    // bCompletedTradeOfferTutorial=true; strTradeLastInventoryContext=730_2; _ga=GA1.2.60627651.1647521838; _gid=GA1.2.2119531704.1648198911; timezoneOffset=28800,0; steamLoginSecure=76561198260390578%7C%7CF839BE3D4E20E3CF48EE7D6C5BC63F045E4ACC6B; strInventoryLastContext=730_2; steamRememberLogin=76561198260390578%7C%7Cf25119b2636624ee4f7df832f1581b47; steamCountry=HK%7C18240b15fb7b895e1b052591399d604f; webTradeEligibility=%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A1647934914%7D; browserid=2512451880424334359; sessionid=55227aa4492d1ad860187e8e; steamMachineAuth76561198260390578=A53FA776BCEF92144FCAF13D67279C7DCF0583F2
    Uri u = Uri.parse(themTradeOfferUrl);
    String token = u.queryParameters['token']!;
    String tradeOfferCreateParams =
        "{\"trade_offer_access_token\": \"" + token + "\"}";
    String message = "";

    /// 1. 拼接header
    Map<String, dynamic> headers = <String, dynamic>{
      'Referer': themTradeOfferUrl,
      'Origin': baseUrl,
      'User-Agent':
          'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_0_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/87.0.4280.67 Safari/537.36',
      'Accept-Language': 'zh-CN,zh;q=0.9,en;q=0.8,zh-TW;q=0.7',
      'Accept-Encoding': '',
      'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
      'Cookie': cookiesServer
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
      headers: headers,
      contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
      connectTimeout: 10000,
      receiveTimeout: 10000,
    ));

    ///发送 FormData:
    ///发起 post 请求 如这里的注册用户信息
    Response<dynamic> response = await dio.post(url, data: formData);
    String result = response.data.toString();
    Log.d("result:" + result);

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

  /// 根据服务端request发送报价
  static Future<bool> sendSteamTradeOfferByRequest(List<String> orderIds,
      int tradeOfferType, TradeOfferRequest tradeOfferRequest) async {
    Map<String, dynamic> headers =
        json.decode(tradeOfferRequest.header!) as Map<String, dynamic>;
    Map<String, dynamic> body =
        json.decode(tradeOfferRequest.body!) as Map<String, dynamic>;
    FormData formData = FormData.fromMap(body);

    Dio dio = Dio(BaseOptions(
      headers: headers,
      contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
      connectTimeout: 10000,
      receiveTimeout: 10000,
    ));

    try {
      Response<dynamic> response =
          await dio.post(tradeOfferRequest.url!, data: formData);
      String result = response.data.toString();
      if (result.contains("tradeofferid")) {
        String jsonStr = json.encode(response.data);
        await BaseNetWork.instance.openapi
            .getTradeOfferApi()
            .tradeOfferUploadResponse(
                tradeUploadResponse: TradeUploadResponse(
              (b) => b
                ..response = jsonStr
                ..clientType = 2
                ..tradeOfferType = tradeOfferType
                ..orderIds = ListBuilder<String>(orderIds.map((e) => e)),
            ));
        return true;
      } else {
        return false;
      }
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 500 &&
            null != e.response?.data["strError"]) {
          // TODO: 根据steam报错表抛出
          String msg = e.response!.data!["strError"].toString();
          throw OperationException(msg: msg);
        } else if (e.response?.statusCode == 401) {
          String msg = toBeginningOfSentenceCase(
              "${S.current.sendTradeOffer}${S.current.fail},${S.current.pleaseLogin} Steam!")!;
          throw OperationException(needSteamLogin: true, msg: msg);
        }
      }
      return false;
    }
  }
}
