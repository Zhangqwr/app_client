import 'dart:convert';
import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/exceptions/operation_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'flutter_log.dart';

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
  static String buildImage({required String? withToken}) {
    if (withToken == null || withToken == "null" || withToken.isEmpty) {
      return '';
    }
    if (withToken.startsWith("https://") || withToken.startsWith("http://")) {
      return withToken;
    }
    return "https://steamcommunity-a.akamaihd.net/economy/image/" + withToken;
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
      SteamWebViewPageRoute(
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
      String jsonStr = json.encode(response.data);
      if (result.contains("tradeofferid")) {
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
        if (!result.contains("strError")) {
          jsonStr = "{\"strError\":\"unknown error\"}";
        }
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
        return false;
      }
    } catch (e) {
      if (e is DioError) {
        String jsonStr = json.encode(e.response?.data);
        if (!jsonStr.contains("strError")) {
          jsonStr = "{\"strError\":\"network error\"}";
        }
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
        if (e.response?.statusCode == 500 &&
            null != e.response?.data["strError"]) {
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

  /// 修改当前用户的steam api key
  static Future<bool> modifyApiKey(String? apiKey) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.modifySteamApi(
        updateSteamApiKey: UpdateSteamApiKey((b) => b..apiKey = apiKey),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return true;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  /// 修改当前用户的steam 交易链接
  static Future<bool> modifyTradeUrl(String? url) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.modifyTradeUrl(
        updateTradeURL: UpdateTradeURL((b) => b..tradeUrl = url),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return true;
      }
      if (resp.statusCode == 200 && resp.data!.code != 0) {
        return false;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  /// 修改库存公开状态
  static Future<bool> modifyInventoryVisibility(int iv) async {
    final api = BaseNetWork.instance.openapi.getAccountApi();
    try {
      Response<PackBool> resp = await api.modifySteamInventoryVisibility(
        updateSteamInventoryVisibility: UpdateSteamInventoryVisibility(
            (b) => b..steamInventoryVisibility = iv),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return true;
      }
      if (resp.statusCode == 200 && resp.data!.code != 0) {
        return false;
      }
    } catch (e) {
      Log.d(e);
    }
    return false;
  }

  /// 获取token、上传cookie，从dCookie（这是app接口的cookie）中获取token，如果setToken为true，需要设为传入的token，
  /// 如果 needUploadCookie 则需要上传cookie（这是steam的cookie）
  static Future<String?> getTokenCookie(List<Cookie> dCookies, bool setToken,
      String? defaultToken, bool needUploadCookie, String? cookies) async {
    String? token;
    for (int i = 0; i < dCookies.length; i++) {
      if (setToken && dCookies[i].name == "Authorization") {
        token = dCookies[i].value;
        break;
      }
    }
    if (setToken && token == null) {
      token = defaultToken;
    }
    Map<String, dynamic>? header =
        (token == null) ? {} : {"Authorization": token};
    if (needUploadCookie) {
      final instance = BaseNetWork.instance.openapi.getMeApi();
      instance.uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = cookies),
          headers: header);
    }
    return token;
  }

  /// 判断是否存在其他账号的steam id
  static bool checkOtherSteamIdWithCookie(
      BuildContext context, Cookie item, Account user) {
    if (item.name.startsWith("steamMachineAuth") &&
        item.name != ("steamMachineAuth" + user.steamId)) {
      return true;
    } else if (item.name == "steamLoginSecure") {
      String steamIdFromCookie = item.value.split("%7C")[0];
      // 如果与cs2go用户steamid不同，提示请使用对应steam账号登录，并重新跳转到登陆界面
      if (steamIdFromCookie != "" && steamIdFromCookie != user.steamId) {
        var cookieManager = CookieManager();
        cookieManager.clearCookies();
        SteamUtils.clearSteamCookies();
        Navigator.of(context).pop("needSteamLogin:error001");
        return false;
      }
    }
    return false;
  }
}
