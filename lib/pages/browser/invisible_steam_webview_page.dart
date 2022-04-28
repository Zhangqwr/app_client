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
import 'package:cs2go_app/generated/l10n.dart';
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

const String inventoryVisibilityJs =
    "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit')";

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

// Future<String> steamLogin() async {
//   final instance = BaseNetWork.instance.openapi.getLoginApi();
//   var result = await instance.stemLoginRegister();
//   if (result.status == 303){
//     return result.realUri;
//   }
// }

class _InvisibleSteamWebViewPageState extends State<InvisibleSteamWebViewPage> {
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
    if (Platform.isAndroid) {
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
      final instance = BaseNetWork.instance.openapi.getMeApi();
      instance.uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = cookies),
          headers: header);
    }
    return token;
  }

  void execJavascript(String js, BuildContext context) async {
    _controller.future.then((controller) async {
      String? ret = "";
      try {
        ret = await controller.runJavascriptReturningResult(js);
      } catch (e) {
        Log.d(e);
      }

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
          bool rs = await modifyInventoryVisibility(p);
          if (rs) {
            if (p != 3) {
              await presentSteamSetInventoryFailDialog(context);
              Navigator.of(context).pop("failed");
            } else {
              await presentSteamSetInventorySuccessDialog(context);
              Navigator.of(context).pop("refresh");
            }
          } else {
            toastInfo(S.current.failedToGetPleaseTryAgain);
            Navigator.of(context).pop("failed");
          }
        } catch (e) {
          toastInfo(S.current.failedToGetPleaseTryAgain);
          Navigator.of(context).pop("failed");
        }
      } else {
        st = st.replaceAll("steamproxy.net", "steamcommunity.com");
        if (st.isNotEmpty &&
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
            await MyCookie.cookieJar
                .saveFromResponse(Uri.parse(ApiConfig.baseURL), dCookies ?? []);

            /// 更新用户信息
            Provider.of<UserModel>(context, listen: false)
                .refreshUserInfo(token: await token);
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if (user != null) {
              context.router.popUntilRoot();
            } else {
              toastInfo(S.current.accountExceptionContactCustomerService);
            }
          } else {
            // 清除cookie
            await Provider.of<UserModel>(context, listen: false).logout();

            final cm = WebviewCookieManager();
            cm.removeCookie(ApiConfig.baseURL);
            dCookies = await cm.getCookies(ApiConfig.baseURL);
            // var cookieManager = CookieManager();
            // cookieManager.clearCookies();

            NavigatorUtils.replaceRoute(
                context, SignUpPageRoute(accountInfo: tet));
          }
        } else {
          st = st.replaceAll("\"", "");
          if (st.isNotEmpty && js.contains("bodyContents_ex")) {
            st = st.split(": ")[1];
            if (st.length != 32) {
              toastInfo(S.current.pleaseManualSettingAPIKey);
              Navigator.of(context).pop("failed");
            } else {
              bool rs = await modifyApiKey(st);
              if (rs) {
                await presentSteamSetKeySuccessDialog(context);
                Navigator.of(context).pop("refresh");
              } else {
                await presentSteamSetKeyFailDialog(context);
                Navigator.of(context).pop("failed");
              }
            }

            // NavigatorUtils.replaceRoute(context, ApiKeyPageRoute(apiKey: st));
          } else if (st.isNotEmpty && js.contains("trade_offer_access_url")) {
            if (st.length < 32) {
              toastInfo(S.current.failedToGetPleaseTryAgain);
              Navigator.of(context).pop("failed");
            } else {
              bool rs = await modifyTradeUrl(st);
              if (rs) {
                await presentSteamSetKeySuccessDialog(context);
                Navigator.of(context).pop("refresh");
              } else {
                await presentSteamSetKeyFailDialog(context);
                Navigator.of(context).pop("failed");
              }
            }
          } else {
            toastInfo(S.current.failedToGetPleaseTryAgain);
            Navigator.of(context).pop("failed");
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
                    WebView(
                      backgroundColor:
                          webViewVisible ? Colors.white : Colors.transparent,
                      initialCookies: widget.initialCookies ?? [],
                      javascriptMode: JavascriptMode.unrestricted,
                      allowsInlineMediaPlayback: true,
                      onWebViewCreated: (WebViewController webViewController) {
                        String url = "";
                        if (widget.url!.contains("/market/eligibilitycheck")) {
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
                              Cookie tc =
                                  Cookie(a.name, Uri.encodeComponent(r));
                              tc.domain = a.domain;
                              tc.path = a.path;
                              c.add(tc);
                              cookies +=
                                  a.name + "=" + Uri.encodeComponent(r) + ";";
                            } else {
                              Cookie tc = Cookie(a.name, a.value);
                              tc.domain = a.domain;
                              tc.path = a.path;
                              c.add(tc);
                              cookies += a.name + "=" + a.value + ";";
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
                            cookies += a.name + "=" + a.value + ";";
                          }

                          cm.setCookies(c);

                          webViewController.loadUrl(url, headers: {
                            "Cookie": cookies,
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
                        logger.i('progress:' + progress.toString());
                        setState(() {
                          _progressValue = progress;
                        });
                      },
                      onWebResourceError: (WebResourceError webviewerrr) {
                        logger.i('webviewerrr:' +
                            webviewerrr.description.toString());
                        // 特殊情况，当包含https://steamcommunity.com/market/eligibilitycheck 是否需要处理
                        if (webviewerrr.description.contains(
                            "https://steamcommunity.com/market/eligibilitycheck")) {
                          Navigator.of(context).pop("eligibilityCheck");
                        } else {
                          toastInfo(S.current.failedToGetPleaseTryAgain);
                          Navigator.of(context).pop("failed");
                        }
                      },
                      onPageFinished: (String url) async {
                        logger.i('onPageFinished:' + url);
                        var _userModel =
                            Provider.of<UserModel>(context, listen: false);
                        Account? user = _userModel.user;
                        String steamIdFromCookie = "";
                        String js = "";
                        // 如果重定向到登陆界面，即steam登录失效，则用可见webview替换，指向登陆地址,登录成功后关闭可见webview，
                        // 透明webview自动跳转并获取应该获取的值
                        if (url.startsWith(
                            "https://steamcommunity.com/login/home")) {
                          Navigator.of(context).pop("needSteamLogin:error002");
                          return;
                        }
                        // execJavascript('window.document.body.innerHTML');
                        final cm = WebviewCookieManager();
                        final gotCookies =
                            await cm.getCookies('https://steamcommunity.com');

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
                          cookies += (item.name + '=' + item.value + '; ');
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
                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/tradeoffers/privacy")) {
                          // setToken = true;
                          js =
                              'window.document.getElementById("trade_offer_access_url").value';
                        }
                        if (url.startsWith(
                                "https://steamcommunity.com/profiles/") &&
                            url.endsWith("/edit/settings")) {
                          // setToken = true;
                          js = inventoryVisibilityJs;
                        }

                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/edit/settings")) {
                          // setToken = true;
                          js = inventoryVisibilityJs;
                        }

                        // dCookies = await cm.getCookies(ApiConfig.baseURL);
                        // getTokenCookie(dCookies, setToken);
                        // 隐藏webview任何时候都不保存到本地
                        // SteamUtils.setSteamCookies(gotCookies);
                        bool noAction = false;
                        if (url.startsWith(
                            "https://steamcommunity.com/market/eligibilitycheck")) {
                          noAction = true;
                        }
                        if (!noAction && js.isNotEmpty) {
                          execJavascript(js, context);
                        } else if (!noAction) {
                          toastInfo(S.current.failedToGetPleaseTryAgain);
                          Navigator.of(context).pop("failed");
                        }
                      },
                      debuggingEnabled: true,
                      javascriptChannels: {
                        JavascriptChannel(
                            name: 'invoke',
                            onMessageReceived: (JavascriptMessage message) {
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
