import 'dart:async';
import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../main.dart';

class InvisibleWebViewPage extends StatefulWidget {
  InvisibleWebViewPage(
    @QueryParam("token") this.token,
    @QueryParam("title") this.title,
    @QueryParam("url") this.url, {
    Key? key,
  }) : super(key: key);

  final String? token;
  final String? title;
  final String? url;

  @override
  _InvisibleWebViewPageState createState() => _InvisibleWebViewPageState();
}

const String inventoryVisibilityJs =
    "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit').substr(window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit').indexOf('PrivacyInventory')+18,1)";

Future<bool> modifyApiKey(String? apiKey) async {
  final api = getOpenapi().getAccountApi();
  try {
    Response<PackBool> resp = await api.modifySteamApi(
      updateSteamApiKey: UpdateSteamApiKey((b) => b..apiKey = apiKey),
    );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return true;
    }
  } catch (e) {
    Flog(e);
  }
  return false;
}

Future<bool> modifyTradeUrl(String? url) async {
  final api = getOpenapi().getAccountApi();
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
    Flog(e);
  }
  return false;
}

Future<bool> modifyInventoryVisibility(int iv) async {
  final api = getOpenapi().getAccountApi();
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
    Flog(e);
  }
  return false;
}

// Future<String> steamLogin() async {
//   final instance = getOpenapi().getLoginApi();
//   var result = await instance.stemLoginRegister();
//   if (result.status == 303){
//     return result.realUri;
//   }
// }

class _InvisibleWebViewPageState extends State<InvisibleWebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();
  var cookies = "";
  List<Cookie>? dCookies;
  bool webViewVisible = false;

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
    if (d.Device.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
  }

  Future<String?> getTokenCookie(List<Cookie>? dCookies, bool setToken) async {
    if (dCookies == null) {
      return null;
    }
    String? token;
    for (int i = 0; i < dCookies.length; i++) {
      var c = dCookies[i];
      logger.i("cookie : ${c.name} ${c.value} ${c.domain}");

      if (setToken && dCookies[i].name == "Authorization") {
        token = dCookies[i].value;
        break;
      }
    }
    if (setToken && token == null) {
      token = widget.token;
    }
    Map<String, dynamic>? header =
        (token == null) ? {} : {"Authorization": token};
    if (setToken) {
      final instance = getOpenapi().getMeApi();
      instance.uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = cookies),
          headers: header);
    }
    return token;
  }

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      var ret = await controller.evaluateJavascript(js);
      logger.i('execJavascript: ' + js);
      var st = ret.toString();
      logger.i('execJavascript return: ' + st);
      st = st.replaceAll("steamproxy.net", "steamcommunity.com");
      st = st.replaceAll("密钥: ", "");
      st = st.replaceAll("Key: ", "");
      if (st.length > 0 &&
          js.contains("window.document.querySelector(\"pre\").innerText")) {
        st = st.replaceAll("\"{", "{");
        st = st.replaceAll("}\"", "}");
        st = st.replaceAll("\\", "");
        PackAccountRegedit? tet =
            standardSerializers.fromJson(PackAccountRegedit.serializer, st);
        // Navigator.pop(context);
        // 如果状态不是-1，跳转到我的页面
        if (tet?.data?.state != -1) {
          var _userModel = Provider.of<UserModel>(context, listen: false);
          // PackAccountRegedit 转 Account
          Future<String?> token = getTokenCookie(dCookies, true);
          await persistCookieJar.saveFromResponse(
              Uri.parse('https://durian.test.vs-n.cn'), dCookies ?? []);

          /// 更新用户信息
          Provider.of<UserModel>(context, listen: false)
              .refreshUserInfo(token: await token);
          Account? user = await _userModel.refreshUserInfoWithNotLogin();
          if (user != null) {
            context.router.popUntilRoot();
          } else {
            toastInfo("账号异常，请联系客服");
          }
        } else {
          // 清除cookie
          await Provider.of<UserModel>(context, listen: false).logout();

          final cm = WebviewCookieManager();
          cm.removeCookie('https://durian.test.vs-n.cn');
          dCookies = await cm.getCookies('https://durian.test.vs-n.cn');
          // var cookieManager = CookieManager();
          // cookieManager.clearCookies();

          NavigatorUtils.replaceRoute(
              context, SignUpPageRoute(accountInfo: tet));
        }
      } else {
        st = st.replaceAll("\"", "");
        if (st.length > 0 && js.contains("bodyContents_ex")) {
          if(st.length<32){
            toastInfo("获取失败，请重试");
            Navigator.of(context).pop("failed");
          }else{
            bool rs = await modifyApiKey(st);
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.of(context).pop("failed");
            }
          }


          // NavigatorUtils.replaceRoute(context, ApiKeyPageRoute(apiKey: st));
        }
        if (st.length > 0 && js.contains("trade_offer_access_url")) {
          if(st.length<32){
            toastInfo("获取失败，请重试");
            Navigator.of(context).pop("failed");
          }else{
            bool rs = await modifyTradeUrl(st);
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.of(context).pop("failed");
            }
          }
        }
        if (st.length > 0 && js.contains(inventoryVisibilityJs)) {
          // 1：私密 2：仅限好友3:公开
          if(st!="1"&&st!="2"&&st!="3"){
            toastInfo("获取失败，请重试");
            Navigator.of(context).pop("failed");
          }else{
            bool rs = await modifyInventoryVisibility(int.parse(st));
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.of(context).pop("failed");
            }
          }

        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<WebViewController>(
        future: _controller.future,
        builder: (context, snapshot) {
          return WillPopScope(
            onWillPop: () async {
              if (snapshot.hasData) {
                final bool canGoBack = await snapshot.data!.canGoBack();
                if (canGoBack) {
                  // 网页可以返回时，优先返回上一页
                  await snapshot.data!.goBack();
                  return Future.value(false);
                }
              }
              return Future.value(true);
            },
            child: Scaffold(
              extendBody: true,
              backgroundColor:
                  webViewVisible ? Colors.black : Colors.transparent,
              appBar: webViewVisible
                  ? AppBar(
                      title: Text(Uri.decodeComponent(widget.title!)),
                      centerTitle: true,
                      backgroundColor: webViewVisible
                          ? AppColors.appBackground
                          : Colors.transparent,
                    )
                  : null,
              body: Visibility(
                visible: webViewVisible,
                maintainState: true,
                child: Stack(
                  children: [
                    WebView(
                      backgroundColor:
                          webViewVisible ? Colors.white : Colors.transparent,
                      initialUrl: Uri.decodeComponent(widget.url!),
                      javascriptMode: JavascriptMode.unrestricted,
                      allowsInlineMediaPlayback: true,
                      onWebViewCreated: (WebViewController webViewController) {
                        _controller.complete(webViewController);
                      },
                      onProgress: (int progress) {
                        setState(() {
                          _progressValue = progress;
                        });
                      },
                      onPageFinished: (String url) async {
                        logger.i('onPageFinished:' + url);
                        // execJavascript('window.document.body.innerHTML');
                        final cm = WebviewCookieManager();
                        final gotCookies =
                            await cm.getCookies('https://steamcommunity.com');

                        bool setToken = false;
                        String js = "";
                        for (var item in gotCookies) {
                          // logger.i(item);
                          cookies += (item.name + '=' + item.value + '; ');
                        }

                        if (url.startsWith(
                                "https://durian.test.vs-n.cn/api/login/steam/processlogin") ||
                            url.startsWith(
                                "http://durian.test.vs-n.cn/api/login/steam/processlogin")) {
                          // 当用户未激活时，不setToken
                          // 其他时候需要setToken
                          js = 'window.document.querySelector("pre").innerText';
                        }
                        if (url.contains(
                            "https://steamcommunity.com/dev/apikey")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                        }
                        if (url.contains(
                            "https://steamcommunity.com/tradeoffer/new/?partner")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("trade_offer_access_url").value';
                        }
                        if (url.startsWith(
                                "https://steamproxy.net/profiles/") &&
                            url.endsWith("/tradeoffers/privacy")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("trade_offer_access_url").value';
                        }

                        if (url.startsWith(
                                "https://steamcommunity.com/profiles/") &&
                            url.endsWith("/tradeoffers/privacy")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("trade_offer_access_url").value';
                        }
                        if (url.startsWith(
                                "https://steamcommunity.com/id/ChanceDoor/") &&
                            url.endsWith("/tradeoffers/privacy")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("trade_offer_access_url").value';
                        }
                        if (url.startsWith(
                                "https://steamcommunity.com/profiles/") &&
                            url.endsWith("/edit/settings")) {
                          setToken = true;
                          js = inventoryVisibilityJs;
                        }
                        // TODO: 需要对个性化域名的用户进行兼容处理
                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/edit/settings")) {
                          setToken = true;
                          js = inventoryVisibilityJs;
                        }
                        dCookies =
                            await cm.getCookies('https://durian.test.vs-n.cn');
                        getTokenCookie(dCookies, setToken);

                        execJavascript(js, context);
                      },
                      debuggingEnabled: true,
                      javascriptChannels: [
                        JavascriptChannel(
                            name: 'invoke',
                            onMessageReceived: (JavascriptMessage message) {
                              logger.i('收到消息${message.message}');
                            })
                      ].toSet(),
                    ),
                    if (_progressValue != 100)
                      LinearProgressIndicator(
                        value: _progressValue / 100,
                        backgroundColor: Colors.transparent,
                        minHeight: 2,
                      )
                    else
                      Shadows.empty,
                  ],
                ),
              ),
            ),
          );
        });
  }
}
