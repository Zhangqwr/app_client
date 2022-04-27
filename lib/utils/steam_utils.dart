import 'dart:convert';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:intl/intl.dart';
import 'package:cs2go_app/api/api.dart';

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
          initialCookies: getFakedSteamCookies()),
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
    WebViewCookie tc = const WebViewCookie(
        name: "sessionid", value: "", domain: "steamcommunity.com");
    c.add(tc);
    return c;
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
