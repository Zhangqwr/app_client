import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/constants/webview_constants.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_success_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SteamWebViewPage extends StatefulWidget {
  const SteamWebViewPage(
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
  _SteamWebViewPageState createState() => _SteamWebViewPageState();
}

/// 按steam 页面可分为：openid登录、页面登录、个人主页、获取api kay、获取交易链接、获取/设置库存公开状态

class _SteamWebViewPageState extends State<SteamWebViewPage> {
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
  bool webViewAlive = true;
  int setStage = 0; // 1-获取交易链接 2-获取 apikey
  String actionText = S.current.obtain;

  @override
  void initState() {
    super.initState();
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

  void setWebViewDead() {
    /// 需要让其跳转到指定页面，保证其不再自动跳转
    _controller.future.then((controller) async {
      controller.loadUrl(Env.envConfig.webBaseUrl);
    });
    setState(() {
      webViewAlive = false;
    });
  }

  void doInventorySet(WebViewController controller) async {
    var ret = await controller
        .runJavascriptReturningResult(WebViewConstants.inventoryJson1);
    Timer(const Duration(milliseconds: 200), () async {
      ret = await controller
          .runJavascriptReturningResult(WebViewConstants.inventoryJson2);
      Timer(const Duration(milliseconds: 2000), () async {
        ret = await controller
            .runJavascriptReturningResult(WebViewConstants.inventoryJson3);
        Timer(const Duration(milliseconds: 200), () async {
          ret = await controller
              .runJavascriptReturningResult(WebViewConstants.inventoryJson2);
          Timer(const Duration(milliseconds: 500), () async {
            setState(() {
              webViewVisible = true;
            });
            ret = await controller.runJavascriptReturningResult(
                'window.document.getElementsByClassName("Error").length');
            // json
            String st = ret.toString();
            if (st == "0") {
              bool rs = await SteamUtils.modifyInventoryVisibility(3);
              if (rs) {
                await presentSteamSetInventorySuccessDialog(context);
                setWebViewDead();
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

  /// 初始化后续操作（js、token、uploadCookie、login）
  Map<String, Object> initOperations(String url) {
    Map<String, Object> result = {
      "js": "",
      "setToken": false,
      "afterLogin": false,
      "isShow": true
    };
    if (url == SteamLink.steamWebLogin ||
        url.startsWith(SteamLink.steamWebLoginPrefix)) {
      // 勾选记住我
      result["js"] = WebViewConstants.clickRememberMeJs;
      setState(() {
        isLogin = true;
      });
    }

    if (url.startsWith(SteamLink.processLogin)) {
      result["js"] = WebViewConstants.getAccountInfoJs;
      result["setToken"] = true;
    }
    if (url.contains(SteamLink.registerApiKey) ||
        url.contains(SteamLink.apikey)) {
      result["js"] = WebViewConstants.getApiKeyJs;
    }
    if (url.contains(SteamLink.tradeOfferLink)) {
      result["js"] = WebViewConstants.getTradeLinkJs;
    }

    if (url.startsWith("https://steamcommunity.com/profiles/") &&
        url.endsWith("/tradeoffers/privacy")) {
      result["js"] = WebViewConstants.getTradeLinkJs;
    }

    if (url.startsWith("https://steamcommunity.com/id/") &&
        url.endsWith("/tradeoffers/privacy")) {
      result["js"] = WebViewConstants.getTradeLinkJs;
    }
    if (url.startsWith("https://steamcommunity.com/profiles/") &&
        url.endsWith("/edit/settings")) {
      result["isShow"] = false;
      result["js"] = WebViewConstants.inventoryVisibilityJs;
    }

    if (url.startsWith("https://steamcommunity.com/id/") &&
        url.endsWith("/edit/settings")) {
      result["isShow"] = false;
      result["js"] = WebViewConstants.inventoryVisibilityJs;
    }
    if ((url.startsWith("https://steamcommunity.com/profiles/") ||
            url.startsWith("https://steamcommunity.com/id/")) &&
        result["js"].toString().isEmpty) {
      // 说明是登录后的页面，提示登录成功，更新cookies 并自动关闭
      result["setToken"] = true;
      result["afterLogin"] = true;
      setState(() {
        isLogin = false;
      });
    }

    setState(() {
      webViewVisible = result["isShow"] as bool;
    });
    return result;
  }

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      var ret = await controller.runJavascriptReturningResult(js);

      if (js == WebViewConstants.clickRememberMeJs) {
        ret = await controller
            .runJavascriptReturningResult(WebViewConstants.scrollToTopJs);
      }
      var st = ret.toString();
      if (st.length > 32 &&
          st.isNotEmpty &&
          js.contains(WebViewConstants.inventoryVisibilityJs)) {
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
          if (p == 3) {
            bool rs = await SteamUtils.modifyInventoryVisibility(p);
            if (rs) {
              await presentSteamSetInventorySuccessDialog(context);
              setWebViewDead();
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
          toastInfo(S.current.failedToGetPleaseTryAgain);
          setWebViewDead();
          Navigator.of(context).pop("failed");
        }
      } else {
        st = st.replaceAll("steamproxy.net", "steamcommunity.com");
        if (st.isNotEmpty && js.contains(WebViewConstants.getAccountInfoJs)) {
          st = st.replaceAll("\"{", "{");
          st = st.replaceAll("}\"", "}");
          st = st.replaceAll("\\", "");
          PackAccountRegedit? tet =
              standardSerializers.fromJson(PackAccountRegedit.serializer, st);

          var _userModel = Provider.of<UserModel>(context, listen: false);
          await MyCookie.setCookies(dCookies, forUri: ApiConfig.baseURL);
          Account? user = await _userModel.refreshUserInfoWithNotLogin();

          if (user != null) {
            eventBusUtil
                .emit(LoginEvent(LoginData(account: user, isNewUser: false)));

            ///  如果交易链接不为空，就是登录，跳转到我的页面
            if (tet?.data?.steamTradeUrl != null &&
                tet?.data?.steamTradeUrl != "") {
              setWebViewDead();
              context.router.popUntilRoot();
            } else {
              /// 打开steam信息设置页
              setWebViewDead();
              NavigatorUtils.replaceRoute(context, const SteamInfoPageRoute());
              return;
            }
          } else {
            toastInfo(S.current.accountExceptionContactCustomerService);
          }
        } else {
          st = st.replaceAll("\"", "");
          if (st.isNotEmpty &&
              st.length > 32 &&
              js.contains("bodyContents_ex")) {
            st = st.split(": ")[1];
            bool rs = await SteamUtils.modifyApiKey(st);
            await presentSteamSetKeySuccessDialog(context, isTradeOffer: false);
            if (rs) {
              setWebViewDead();
              Navigator.of(context).pop("refresh");
            } else {
              setState(() {
                manualGet = true;
                setStage = 2;
              });
              presentSteamSetKeyFailDialog(context, isTradeOffer: false);
            }
            return;
          }
          if (st.isNotEmpty &&
              st != "null" &&
              js.contains("trade_offer_access_url")) {
            bool rs = await SteamUtils.modifyTradeUrl(st);
            if (rs) {
              await presentSteamSetKeySuccessDialog(context,
                  isTradeOffer: true);
              setWebViewDead();
              Navigator.of(context).pop("refresh");
            } else {
              setState(() {
                manualGet = true;
                setStage = 1;
              });
              presentSteamSetKeyFailDialog(context, isTradeOffer: true);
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
      actionText = S.current.oneKeySet;
    }
    return FutureBuilder<WebViewController>(
        future: _controller.future,
        builder: (context, snapshot) {
          return WillPopScope(
            onWillPop: () async {
              // if (snapshot.hasData) {
              //   final bool canGoBack = await snapshot.data!.canGoBack();
              //   if (canGoBack) {
              //     // 网页可以返回时，点击返回
              //     await snapshot.data!.goBack();
              //     return Future.value(false);
              //   }
              // }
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
                                snapshot.data!
                                    .runJavascriptReturningResult(
                                        WebViewConstants.getTradeLinkJs)
                                    .then((result) async {
                                  String st = result.toString();
                                  st = st.replaceAll(
                                      "steamproxy.net", "steamcommunity.com");
                                  st = st.replaceAll("密钥: ", "");
                                  st = st.replaceAll("Key: ", "");
                                  bool rs = await SteamUtils.modifyTradeUrl(st);
                                  if (rs) {
                                    toastInfo(S.current.success);
                                    setWebViewDead();
                                    Navigator.of(context).pop("refresh");
                                  } else {
                                    toastInfo(
                                        S.current.failedToGetPleaseTryAgain);
                                  }
                                  return;
                                });
                              } else if (setStage == 2) {
                                snapshot.data!
                                    .runJavascriptReturningResult(
                                        WebViewConstants.getApiKeyJs)
                                    .then((result) async {
                                  String st = result.toString();
                                  st = st.replaceAll(
                                      "steamproxy.net", "steamcommunity.com");
                                  st = st.replaceAll("密钥: ", "");
                                  st = st.replaceAll("Key: ", "");
                                  bool rs = await SteamUtils.modifyApiKey(st);
                                  if (rs) {
                                    toastInfo(S.current.success);
                                    setWebViewDead();
                                    Navigator.of(context).pop("refresh");
                                  } else {
                                    toastInfo(
                                        S.current.failedToGetPleaseTryAgain);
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
                      child: (!webViewAlive)
                          ? Container()
                          : WebView(
                              backgroundColor: webViewVisible
                                  ? Colors.black
                                  : Colors.transparent,
                              initialCookies: widget.initialCookies ?? [],
                              javascriptMode: JavascriptMode.unrestricted,
                              allowsInlineMediaPlayback: true,
                              onWebViewCreated:
                                  (WebViewController webViewController) {
                                if (!mounted) {
                                  return;
                                }

                                /// 该方法块是绕过steam的检查，伪造cookie，并load
                                String url = "";

                                /// 会被重定向到steam的检查地址，需要人工刷新webTradeEligibility的时间戳再重新load
                                if (widget.url!
                                    .contains("/market/eligibilitycheck")) {
                                  url = widget.url!;
                                } else {
                                  url = Uri.decodeComponent(widget.url!);
                                }
                                if (widget.initialCookies != null) {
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

                                      /// 去重
                                      if (tempCookies
                                          .contains("webTradeEligibility")) {
                                        continue;
                                      }
                                      Cookie tc = Cookie(
                                          a.name, Uri.encodeComponent(r));
                                      tc.domain = a.domain;
                                      tc.path = a.path;
                                      c.add(tc);
                                      tempCookies += a.name +
                                          "=" +
                                          Uri.encodeComponent(r) +
                                          ";";
                                    } else {
                                      if (a.value == "" ||
                                          tempCookies.contains(a.name)) {
                                        continue;
                                      }
                                      Cookie tc = Cookie(a.name, a.value);
                                      tc.domain = a.domain;
                                      tc.path = a.path;
                                      c.add(tc);
                                      tempCookies +=
                                          a.name + "=" + a.value + ";";
                                    }
                                  }
                                  // 手动添加
                                  String milliseconds = DateTime.now()
                                      .millisecondsSinceEpoch
                                      .toString();
                                  if (!hasEligibility) {
                                    WebViewCookie a = WebViewCookie(
                                        name: "webTradeEligibility",
                                        domain: "steamcommunity.com",
                                        value:
                                            '${WebViewConstants.webTradeEligibilityPrefix}$milliseconds${WebViewConstants.webTradeEligibilityPostfix}',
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
                                        WebViewConstants.steamUserAgent
                                  });
                                } else {
                                  webViewController.loadUrl(url, headers: {
                                    "User-Agent":
                                        WebViewConstants.steamUserAgent
                                  });
                                }

                                _controller.complete(webViewController);
                              },
                              onProgress: (int progress) {
                                if (!mounted) {
                                  return;
                                }
                                setState(() {
                                  _progressValue = progress;
                                });
                              },
                              onWebResourceError: (WebResourceError e) {
                                if (!mounted) {
                                  return;
                                }

                                /// 忽略cancel类error
                                if (e.errorCode != -999) {
                                  toastInfo(S.current.networkError);
                                  setWebViewDead();
                                  Navigator.of(context).pop("failed");
                                }
                              },
                              onPageFinished: (String url) async {
                                if (!mounted) {
                                  return;
                                }
                                logger.i('onPageFinished:' + url);
                                var _userModel = Provider.of<UserModel>(context,
                                    listen: false);
                                Account? user = _userModel.user;
                                final cm = WebviewCookieManager();
                                final gotCookies = await cm
                                    .getCookies('https://steamcommunity.com');

                                /// 获取steam cookie 进行整理
                                for (var item in gotCookies) {
                                  // 如果能获取当前登录用户steamid，则排除非本steamid的steamAuth
                                  bool exclude = false;
                                  if (user != null) {
                                    exclude =
                                        SteamUtils.checkOtherSteamIdWithCookie(
                                            context, item, user);
                                  }
                                  if (!exclude) {
                                    cookies +=
                                        (item.name + '=' + item.value + '; ');
                                  }
                                }

                                /// 初始化操作所需变量
                                Map<String, Object> rs = initOperations(url);

                                /// 获取本站cookie中的token
                                dCookies =
                                    await cm.getCookies(ApiConfig.baseURL);
                                await SteamUtils.getTokenCookie(
                                    dCookies,
                                    rs["setToken"] as bool,
                                    widget.token,
                                    rs["setToken"] as bool,
                                    cookies);

                                /// 不是在进行登录操作，就把steam cookie更新到本地（TODO: 是否完全抛弃本地cookie，每次都从服务器取）
                                if (!isLogin) {
                                  // 保存到本地
                                  SteamUtils.setSteamCookies(gotCookies);
                                }
                                if (rs["afterLogin"] as bool) {
                                  toastInfo(S.current.success);
                                  setWebViewDead();
                                  Navigator.of(context).pop("refresh");
                                  return;
                                }
                                execJavascript(rs["js"].toString(), context);
                              },
                              debuggingEnabled: true,
                              javascriptChannels: {
                                JavascriptChannel(
                                    name: 'invoke',
                                    onMessageReceived:
                                        (JavascriptMessage message) {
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
