import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_success_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatefulWidget {
  const WebViewPage(
    @QueryParam("token") this.token,
    @QueryParam("title") this.title,
    @QueryParam("url") this.url,
    @QueryParam("initialCookies") this.initialCookies, {
    Key? key,
  }) : super(key: key);

  final String? token;
  final String? title;
  final String? url;
  final List<WebViewCookie>? initialCookies;

  @override
  _WebViewPageState createState() => _WebViewPageState();
}

const String inventoryVisibilityJs =
    "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit')";

String inventoryJson1 =
    "window.document.getElementsByClassName('ProfilePrivacyDropDown')[1].click()";
String inventoryJson2 =
    "window.document.getElementsByClassName('contextMenuItem')[0].click()";
String inventoryJson3 =
    "window.document.getElementsByClassName('ProfilePrivacyDropDown')[4].click()";

Future<bool> modifyApiKey(String? apiKey) async {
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

Future<bool> modifyTradeUrl(String? url) async {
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

Future<bool> modifyInventoryVisibility(int iv) async {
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

class _WebViewPageState extends State<WebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();
  var cookies = "";
  late List<Cookie> dCookies;
  bool webViewVisible = false;
  final cm = WebviewCookieManager();
  Timer? countdownTimer; // 用于周期获取库存公开状态
  bool isLogin = false;
  bool manualGet = false;
  int setStage = 0; // 1-获取交易链接 2-获取 apikey
  String actionText = "自动获取";

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
  }

  @override
  void dispose() {
    if (countdownTimer != null) {
      countdownTimer?.cancel();
    }
    super.dispose();
  }

  Future<String?> getTokenCookie(List<Cookie> dCookies, bool setToken) async {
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
      final instance = BaseNetWork.instance.openapi.getMeApi();
      instance.uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = cookies),
          headers: header);
    }
    return token;
  }

  void doJavaScript(String js) {
    execJavascript(js, context);
  }

  void doInventorySet(WebViewController controller) async {
    var ret = await controller.runJavascriptReturningResult(inventoryJson1);
    Timer(const Duration(milliseconds: 200), () async {
      ret = await controller.runJavascriptReturningResult(inventoryJson2);
      Timer(const Duration(milliseconds: 2000), () async {
        ret = await controller.runJavascriptReturningResult(inventoryJson3);
        Timer(const Duration(milliseconds: 200), () async {
          ret = await controller.runJavascriptReturningResult(inventoryJson2);
          Timer(const Duration(milliseconds: 500), () async {
            setState(() {
              webViewVisible = true;
            });
            ret = await controller.runJavascriptReturningResult(
                'window.document.getElementsByClassName("Error").length');
            // json
            String st = ret.toString();
            if (st == "0") {
              bool rs = await modifyInventoryVisibility(3);
              if (rs) {
                await presentSteamSetInventorySuccessDialog(context);
                Navigator.of(context).pop("refresh");
              } else {
                setState(() {
                  manualGet = true;
                  setStage = 3;
                });
                await presentSteamSetInventoryFailDialog(context);
              }
            } else {
              toastInfo("设置失败，请重试");
              setState(() {
                manualGet = true;
                setStage = 3;
              });
            }
          });
        });
      });
    });
  }

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      var ret = await controller.runJavascriptReturningResult(js);
      logger.i('execJavascript: ' + js);
      var st = ret.toString();
      logger.i('execJavascript return: ' + st);
      if (st.length > 32 &&
          st.isNotEmpty &&
          js.contains(inventoryVisibilityJs)) {
        // json
        st = st.replaceAll("\\\"", "\"");
        st = st.replaceAll("\"{", "{");
        st = st.replaceAll("}\"", "}");
        try {
          Map<String, dynamic> d = json.decode(st) as Map<String, dynamic>;
          // 0-未获取 1-私密 2-好友可见 3-公开 4-个资未公开
          int totalPrivacy =
              d["Privacy"]["PrivacySettings"]["PrivacyProfile"] as int;
          int inventoryPrivacy =
              d["Privacy"]["PrivacySettings"]["PrivacyInventory"] as int;

          int p = totalPrivacy != 3 ? 4 : inventoryPrivacy;
          // countdownTimer ??= Timer.periodic(const Duration(seconds: 1), (timer) {
          //         doJavaScript(js);
          //       });
          if (p == 3) {
            bool rs = await modifyInventoryVisibility(p);
            if (rs) {
              await presentSteamSetInventorySuccessDialog(context);
              Navigator.of(context).pop("refresh");
            } else {
              setState(() {
                manualGet = true;
                setStage = 3;
              });
              await presentSteamSetInventoryFailDialog(context);
            }
          } else {
            doInventorySet(controller);
          }
        } catch (e) {
          toastInfo("获取失败，请重试");
          Navigator.of(context).pop("failed");
        }
      } else {
        st = st.replaceAll("steamproxy.net", "steamcommunity.com");
        // st = st.replaceAll("密钥: ", "");
        // st = st.replaceAll("Key: ", "");
        if (st.isNotEmpty &&
            js.contains("window.document.querySelector(\"pre\").innerText")) {
          st = st.replaceAll("\"{", "{");
          st = st.replaceAll("}\"", "}");
          st = st.replaceAll("\\", "");
          PackAccountRegedit? tet =
              standardSerializers.fromJson(PackAccountRegedit.serializer, st);
          // 如果状态不是-1，跳转到我的页面
          if (tet?.data?.state != 1000) {
            var _userModel = Provider.of<UserModel>(context, listen: false);
            // String? token = await getTokenCookie(dCookies, false);
            await MyCookie.cookieJar
                .saveFromResponse(Uri.parse(ApiConfig.baseURL), dCookies);

            /// 更新用户信息
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if (user != null) {
              context.router.popUntilRoot();
            } else {
              toastInfo("账号异常，请联系客服");
            }
          } else {
            // 自动激活
            try {
              final instance = BaseNetWork.instance.openapi.getLoginApi();
              var user = await instance.onSteamactivate(
                  steamHash: tet?.data?.steamHash);
              if (user.data!.code == 0) {
                var _userModel = Provider.of<UserModel>(context, listen: false);
                _userModel.saveUser(user.data!.data!);
                //激活并成功，打开steam信息设置页
                /// 更新用户信息
                Account? newUser =
                    await _userModel.refreshUserInfoWithNotLogin();
                if (newUser != null) {
                  NavigatorUtils.replaceRoute(
                      context, SteamInfoPageRoute(accountInfo: tet));
                  return;
                } else {
                  toastInfo("账号异常，请联系客服");
                }
              } else {
                toastInfo(user.data!.msg.toString());
              }
            } catch (e) {
              logger.e("api OnSteamActivate: error ", e);
            }
          }
        } else {
          st = st.replaceAll("\"", "");
          if (st.isNotEmpty &&
              st.length > 32 &&
              js.contains("bodyContents_ex")) {
            st = st.split(": ")[1];
            bool rs = await modifyApiKey(st);
            await presentSteamSetKeySuccessDialog(context);
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              setState(() {
                manualGet = true;
                setStage = 2;
              });
              presentSteamSetKeyFailDialog(context);
            }
            return;
          }
          if (st.isNotEmpty && js.contains("trade_offer_access_url")) {
            bool rs = await modifyTradeUrl(st);
            if (rs) {
              await presentSteamSetKeySuccessDialog(context);
              Navigator.of(context).pop("refresh");
            } else {
              setState(() {
                manualGet = true;
                setStage = 1;
              });
              presentSteamSetKeyFailDialog(context);
            }
            return;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (setStage == 3) {
      actionText = "一键公开";
    }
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
              backgroundColor: Colors.black,
              appBar: AppBar(
                  leading: const CustomBackButton(),
                  title: Text(Uri.decodeComponent(widget.title!)),
                  centerTitle: true,
                  actions: [
                    manualGet
                        ? TextButton(
                            style: ButtonStyle(
                                foregroundColor:
                                    MaterialStateProperty.all(Colors.black)),
                            onPressed: () async {
                              if (setStage == 1) {
                                String js =
                                    'window.document.getElementById("trade_offer_access_url").value';
                                snapshot.data!
                                    .runJavascriptReturningResult(js)
                                    .then((result) async {
                                  String st = result.toString();
                                  st = st.replaceAll(
                                      "steamproxy.net", "steamcommunity.com");
                                  st = st.replaceAll("密钥: ", "");
                                  st = st.replaceAll("Key: ", "");
                                  bool rs = await modifyTradeUrl(st);
                                  if (rs) {
                                    toastInfo("获取成功");
                                    Navigator.of(context).pop("refresh");
                                  } else {
                                    toastInfo("获取失败，请重试");
                                  }
                                  return;
                                });
                              } else if (setStage == 2) {
                                String js =
                                    'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                                snapshot.data!
                                    .runJavascriptReturningResult(js)
                                    .then((result) async {
                                  String st = result.toString();
                                  st = st.replaceAll(
                                      "steamproxy.net", "steamcommunity.com");
                                  st = st.replaceAll("密钥: ", "");
                                  st = st.replaceAll("Key: ", "");
                                  bool rs = await modifyApiKey(st);
                                  if (rs) {
                                    toastInfo("获取成功");
                                    Navigator.of(context).pop("refresh");
                                  } else {
                                    toastInfo("获取失败，请重试");
                                  }
                                  return;
                                });
                              } else if (setStage == 3) {
                                doInventorySet(snapshot.data!);
                              }
                            },
                            child: Text(
                              actionText,
                              style: const TextStyle(
                                fontSize: 10,
                              ),
                            ),
                          )
                        : Container()
                  ],
                  backgroundColor: AppColors.appBackground),
              body: Stack(
                children: [
                  Visibility(
                      visible: webViewVisible,
                      maintainState: true,
                      child: WebView(
                        backgroundColor:
                            webViewVisible ? Colors.black : Colors.transparent,
                        initialCookies: widget.initialCookies ?? [],
                        javascriptMode: JavascriptMode.unrestricted,
                        allowsInlineMediaPlayback: true,
                        onWebViewCreated:
                            (WebViewController webViewController) {
                          String url = "";
                          if (widget.url!
                              .contains("/market/eligibilitycheck")) {
                            url = widget.url!;
                          } else {
                            url = Uri.decodeComponent(widget.url!);
                          }
                          if (widget.initialCookies != null) {
                            // var cookieManager = CookieManager();
                            // cookieManager.clearCookies();
                            final cm = WebviewCookieManager();
                            String tempCookies = "";
                            List<Cookie> c = [];
                            bool hasEligibility = false;
                            for (int i = 0;
                                i < widget.initialCookies!.length;
                                i++) {
                              WebViewCookie a = widget.initialCookies![i];
                              // 计算时间戳
                              if (a.name == "webTradeEligibility") {
                                hasEligibility = true;
                                Map<String, dynamic> d = json.decode(
                                        Uri.decodeComponent(
                                            Uri.decodeComponent(a.value)))
                                    as Map<String, dynamic>;
                                // 当前时间戳
                                d["time_checked"] =
                                    DateTime.now().millisecondsSinceEpoch;
                                String r = json.encode(d);
                                Cookie tc =
                                    Cookie(a.name, Uri.encodeComponent(r));
                                tc.domain = a.domain;
                                tc.path = a.path;
                                c.add(tc);
                                tempCookies +=
                                    a.name + "=" + Uri.encodeComponent(r) + ";";
                              } else {
                                Cookie tc = Cookie(a.name, a.value);
                                tc.domain = a.domain;
                                tc.path = a.path;
                                c.add(tc);
                                tempCookies += a.name + "=" + a.value + ";";
                              }
                            }
                            // 手动添加
                            if (!hasEligibility) {
                              WebViewCookie a = WebViewCookie(
                                  name: "webTradeEligibility",
                                  domain: "steamcommunity.com",
                                  value:
                                      "%7B%22allowed%22%3A1%2C%22allowed_at_time%22%3A0%2C%22steamguard_required_days%22%3A15%2C%22new_device_cooldown_days%22%3A7%2C%22time_checked%22%3A" +
                                          DateTime.now()
                                              .millisecondsSinceEpoch
                                              .toString() +
                                          "%7D",
                                  path: "/");
                              Cookie tc = Cookie(a.name, a.value);
                              tc.domain = a.domain;
                              tc.path = a.path;
                              c.add(tc);
                              tempCookies += a.name + "=" + a.value + ";";
                            }
                            cm.setCookies(c);

                            webViewController.loadUrl(url, headers: {
                              "Cookie": tempCookies,
                              "User-Agent":
                                  "Mozilla/5.0 (iPhone; CPU iPhone OS 15_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148"
                            });
                          } else {
                            webViewController.loadUrl(url, headers: {
                              "User-Agent":
                                  "Mozilla/5.0 (iPhone; CPU iPhone OS 15_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148"
                            });
                          }

                          _controller.complete(webViewController);
                        },
                        onProgress: (int progress) {
                          setState(() {
                            _progressValue = progress;
                          });
                        },
                        onWebResourceError: (WebResourceError webviewerrr) {
                          logger.i('webviewerrr:' +
                              webviewerrr.description.toString());
                          toastInfo("网络异常，请重试");
                          Navigator.of(context).pop("failed");
                        },
                        onPageFinished: (String url) async {
                          var _userModel =
                              Provider.of<UserModel>(context, listen: false);
                          Account? user = _userModel.user;
                          String steamIdFromCookie = "";
                          bool isShow = true;
                          logger.i('onPageFinished:' + url);
                          final cm = WebviewCookieManager();

                          final gotCookies =
                              await cm.getCookies('https://steamcommunity.com');

                          bool setToken = false;
                          String js = "";
                          // String debugText = "";

                          for (var item in gotCookies) {
                            // logger.i(item);
                            // 如果能获取当前登录用户steamid，则排除非本steamid的steamAuth
                            bool exclude = false;

                            if (user != null) {
                              if (item.name.startsWith("steamMachineAuth") &&
                                  item.name !=
                                      ("steamMachineAuth" + user.steamId)) {
                                exclude = true;
                              }
                              // 从steamLoginSecure获取steamid
                              if (item.name == "steamLoginSecure") {
                                steamIdFromCookie = item.value.split("%7C")[0];
                                // 如果与cs2go用户steamid不同，提示请使用对应steam账号登录，并重新跳转到登陆界面
                                if (steamIdFromCookie != "" &&
                                    steamIdFromCookie != user.steamId) {
                                  var cookieManager = CookieManager();
                                  cookieManager.clearCookies();
                                  SteamUtils.clearSteamCookies();
                                  Navigator.of(context)
                                      .pop("needSteamLogin:error001");
                                  return;
                                }
                              }
                            }
                            if (!exclude) {
                              cookies += (item.name + '=' + item.value + '; ');
                            }
                          }
                          if (url ==
                              "https://steamcommunity.com/login/home/?from=need_steam_login") {
                            // 勾选记住我
                            js =
                                'window.document.getElementById("remember_login").click();';
                            setState(() {
                              isLogin = true;
                            });
                          }

                          if (url.startsWith(SteamLink.processLogin)) {
                            js =
                                'window.document.querySelector("pre").innerText';
                            setToken = true;
                          }
                          if (url.contains(
                              "https://steamcommunity.com/dev/registerkey")) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                          }
                          if (url.contains(SteamLink.apikey)) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                          }
                          if (url.contains(
                              "https://steamcommunity.com/tradeoffer/new/?partner")) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("trade_offer_access_url").value';
                          }
                          if (url.startsWith(
                                  "https://steamproxy.net/profiles/") &&
                              url.endsWith("/tradeoffers/privacy")) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("trade_offer_access_url").value';
                          }

                          if (url.startsWith(
                                  "https://steamcommunity.com/profiles/") &&
                              url.endsWith("/tradeoffers/privacy")) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("trade_offer_access_url").value';
                          }
                          if (url.startsWith(
                                  "https://steamcommunity.com/id/") &&
                              url.endsWith("/tradeoffers/privacy")) {
                            // setToken = true;
                            js =
                                'window.document.getElementById("trade_offer_access_url").value';
                          }
                          if (url.startsWith(
                                  "https://steamcommunity.com/profiles/") &&
                              url.endsWith("/edit/settings")) {
                            // setToken = true;
                            isShow = false;

                            js = inventoryVisibilityJs;
                          }
                          // TODO: 需要对个性化域名的用户进行兼容处理
                          if (url.startsWith(
                                  "https://steamcommunity.com/id/") &&
                              url.endsWith("/edit/settings")) {
                            // setToken = true;
                            isShow = false;
                            js = inventoryVisibilityJs;
                          }
                          bool afterLogin = false;
                          if ((url.startsWith(
                                      "https://steamcommunity.com/profiles/") ||
                                  url.startsWith(
                                      "https://steamcommunity.com/id/")) &&
                              js.isEmpty) {
                            // 说明是登录后的页面，提示登录成功，更新cookies 并自动关闭
                            setToken = true;
                            afterLogin = true;
                            isLogin = false;
                          }

                          setState(() {
                            webViewVisible = isShow;
                          });
                          dCookies = await cm.getCookies(ApiConfig.baseURL);
                          await getTokenCookie(dCookies, setToken);
                          if (!isLogin) {
                            // 保存到本地
                            SteamUtils.setSteamCookies(gotCookies);
                          }
                          if (afterLogin) {
                            toastInfo("登录成功");
                            Navigator.of(context).pop("refresh");
                            return;
                          }

                          execJavascript(js, context);
                        },
                        debuggingEnabled: true,
                        javascriptChannels: {
                          JavascriptChannel(
                              name: 'invoke',
                              onMessageReceived: (JavascriptMessage message) {
                                logger.i('收到消息${message.message}');
                              })
                        },
                      )),
                  if (_progressValue != 100)
                    LinearProgressIndicator(
                      value: _progressValue / 100,
                      color: AppColors.primaryYellow,
                      minHeight: 5,
                    )
                  else
                    Shadows.empty,
                ],
              ),
            ),
          );
        });
  }
}
