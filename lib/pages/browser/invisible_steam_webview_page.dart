import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/constants/webview_constants.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_inventory_success_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_fail_dialog.dart';
import 'package:cs2go_app/dialogs/steam_set_key_success_dialog.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class InvisibleSteamWebViewPage extends StatefulWidget {
  const InvisibleSteamWebViewPage(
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
  _InvisibleSteamWebViewPageState createState() =>
      _InvisibleSteamWebViewPageState();
}

class _InvisibleSteamWebViewPageState extends State<InvisibleSteamWebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();
  var cookies = "";
  List<Cookie>? dCookies;
  bool webViewVisible = false;
  bool webViewAlive = true;

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
  }

  /// 初始化后续操作（js）
  Map<String, Object> initOperations(String url) {
    Map<String, Object> result = {"js": "", "noAction": false};
    if (url.contains(SteamLink.apikey) ||
        url.contains(SteamLink.registerApiKey)) {
      result["js"] = WebViewConstants.getApiKeyJs;
    }
    if (url.contains(SteamLink.tradeOfferLink) ||
        (url.startsWith(SteamLink.profileLink) &&
            url.endsWith("/tradeoffers/privacy")) ||
        (url.startsWith("https://steamcommunity.com/id/") &&
            url.endsWith("/tradeoffers/privacy"))) {
      result["js"] = WebViewConstants.getTradeLinkJs;
    }
    if (url.startsWith(SteamLink.profileLink) &&
        url.endsWith("/edit/settings")) {
      result["js"] = WebViewConstants.inventoryVisibilityJs;
    }
    if (url.startsWith("https://steamcommunity.com/id/") &&
        url.endsWith("/edit/settings")) {
      result["js"] = WebViewConstants.inventoryVisibilityJs;
    }

    /// 不自动报错请重试并返回的情况
    /// TODO: 暂时都不返回
    // if (url.startsWith(SteamLink.eligibilityCheckLink) || url.startsWith(Env.envConfig.webBaseUrl)) {
    if ((result["js"] as String).isEmpty) {
      result["noAction"] = true;
    }

    return result;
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

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      String? ret = "";
      try {
        ret = await controller.runJavascriptReturningResult(js);
      } catch (e) {
        Log.d(e);
      }
      var st = ret.toString();
      if (st.length > 32 &&
          st.isNotEmpty &&
          js.contains(WebViewConstants.inventoryVisibilityJs)) {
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
          bool rs = await SteamUtils.modifyInventoryVisibility(p);
          if (rs) {
            if (p != 3) {
              await presentSteamSetInventoryFailDialog(context);
              setWebViewDead();
              Navigator.of(context).pop("failed");
            } else {
              await presentSteamSetInventorySuccessDialog(context);
              setWebViewDead();
              Navigator.of(context).pop("refresh");
            }
          } else {
            toastInfo(S.current.failedToGetPleaseTryAgain);
            setWebViewDead();
            Navigator.of(context).pop("failed");
          }
        } catch (e) {
          toastInfo(S.current.failedToGetPleaseTryAgain);
          setWebViewDead();
          Navigator.of(context).pop("failed");
        }
      } else {
        /// 获取apikey
        st = st.replaceAll("steamproxy.net", "steamcommunity.com");
        st = st.replaceAll("\"", "");
        if (st.isNotEmpty && js.contains("bodyContents_ex")) {
          List<String> stArr = st.split(": ");
          if (stArr.length < 2) {
            /// 视为未设置apikey，执行设置apikey的方法（js）
            String revokeApiKeyJs1 =
                'document.getElementById("domain").value="csgo"';
            String revokeApiKeyJs2 =
                'document.getElementById("agreeToTerms").click()';
            String revokeApiKeyJs3 =
                'document.getElementsByName("Submit")[0].click()';
            String? jsRet = "";
            try {
              jsRet = await controller
                  .runJavascriptReturningResult(revokeApiKeyJs1);
              jsRet = await controller
                  .runJavascriptReturningResult(revokeApiKeyJs2);
              jsRet = await controller
                  .runJavascriptReturningResult(revokeApiKeyJs3);
            } catch (e) {
              Log.d(e);
              Log.d(jsRet.toString());
              Navigator.of(context).pop("failed");
            }
            return;
          }
          st = st.split(": ")[1];
          if (st.length != 32) {
            toastInfo(S.current.pleaseManualSettingAPIKey);
            setWebViewDead();
            Navigator.of(context).pop("failed");
          } else {
            bool rs = await SteamUtils.modifyApiKey(st);
            if (rs) {
              await presentSteamSetKeySuccessDialog(context,
                  isTradeOffer: false);
              setWebViewDead();
              Navigator.of(context).pop("refresh");
            } else {
              await presentSteamSetKeyFailDialog(context, isTradeOffer: false);
              setWebViewDead();
              Navigator.of(context).pop("failed");
            }
          }
        } else if (st.isNotEmpty && js.contains("trade_offer_access_url")) {
          if (st.length < 32) {
            toastInfo(S.current.failedToGetPleaseTryAgain);
            setWebViewDead();
            Navigator.of(context).pop("failed");
          } else {
            bool rs = await SteamUtils.modifyTradeUrl(st);
            if (rs) {
              await presentSteamSetKeySuccessDialog(context,
                  isTradeOffer: true);
              setWebViewDead();
              Navigator.of(context).pop("refresh");
            } else {
              await presentSteamSetKeyFailDialog(context, isTradeOffer: true);
              setWebViewDead();
              Navigator.of(context).pop("failed");
            }
          }
        } else {
          toastInfo(S.current.failedToGetPleaseTryAgain);
          setWebViewDead();
          Navigator.of(context).pop("failed");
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
                      leading: const CustomBackButton(),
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
                    (!webViewAlive)
                        ? Container()
                        : WebView(
                            backgroundColor: webViewVisible
                                ? Colors.white
                                : Colors.transparent,
                            initialCookies: widget.initialCookies ?? [],
                            javascriptMode: JavascriptMode.unrestricted,
                            allowsInlineMediaPlayback: true,
                            onWebViewCreated:
                                (WebViewController webViewController) {
                              if (!mounted) {
                                return;
                              }
                              String url = "";
                              if (widget.url!
                                  .contains("/market/eligibilitycheck")) {
                                url = widget.url!;
                              } else {
                                url = Uri.decodeComponent(widget.url!);
                              }
                              if (widget.initialCookies != null) {
                                final cm = WebviewCookieManager();
                                // cm.clearCookies();
                                String cookies = "";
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
                                    if (cookies
                                        .contains("webTradeEligibility")) {
                                      continue;
                                    }
                                    Cookie tc =
                                        Cookie(a.name, Uri.encodeComponent(r));
                                    tc.domain = a.domain;
                                    tc.path = a.path;
                                    c.add(tc);
                                    cookies += a.name +
                                        "=" +
                                        Uri.encodeComponent(r) +
                                        ";";
                                  } else {
                                    /// 去重
                                    if (a.value == "" ||
                                        cookies.contains(a.name)) {
                                      continue;
                                    }
                                    Cookie tc = Cookie(a.name, a.value);
                                    tc.domain = a.domain;
                                    tc.path = a.path;
                                    c.add(tc);
                                    cookies += a.name + "=" + a.value + ";";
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
                                  cookies += a.name + "=" + a.value + ";";
                                }

                                cm.setCookies(c);

                                webViewController.loadUrl(url, headers: {
                                  "Cookie": cookies,
                                  "User-Agent": WebViewConstants.steamUserAgent
                                });
                              } else {
                                webViewController.loadUrl(url, headers: {
                                  "User-Agent": WebViewConstants.steamUserAgent
                                });
                              }
                              _controller.complete(webViewController);
                            },
                            onProgress: (int progress) {
                              if (!mounted) {
                                return;
                              }
                              logger.i('progress:' + progress.toString());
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
                                if (e.description
                                    .contains(SteamLink.eligibilityCheckLink)) {
                                  setWebViewDead();
                                  Navigator.of(context).pop("eligibilityCheck");
                                } else {
                                  toastInfo(
                                      S.current.failedToGetPleaseTryAgain);
                                  setWebViewDead();
                                  Navigator.of(context).pop("failed");
                                }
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
                              // 如果重定向到登陆界面，即steam登录失效，则用可见webview替换，指向登陆地址,登录成功后关闭可见webview，
                              // 透明webview自动跳转并获取应该获取的值
                              if (url
                                  .startsWith(SteamLink.steamWebLoginPrefix)) {
                                Navigator.of(context)
                                    .pop("needSteamLogin:error002");
                                setWebViewDead();
                                return;
                              }

                              final cm = WebviewCookieManager();
                              final gotCookies = await cm
                                  .getCookies('https://steamcommunity.com');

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
                              if (!(rs["noAction"] as bool) &&
                                  rs["js"].toString().isNotEmpty) {
                                execJavascript(rs["js"].toString(), context);
                              } else if (!(rs["noAction"] as bool)) {
                                toastInfo(S.current.failedToGetPleaseTryAgain);
                                setWebViewDead();
                                Navigator.of(context).pop("failed");
                              }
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
