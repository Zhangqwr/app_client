import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/api_config.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../main.dart';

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

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
    if (d.Device.isAndroid) {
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
      final instance = getOpenapi().getMeApi();
      instance.uploadCookies(
          cookiesRequest: CookiesRequest((c) => c..data = cookies),
          headers: header);
    }
    return token;
  }

  void doJavaScript(String js) {
    execJavascript(js, context);
  }

  void execJavascript(String js, BuildContext context) async {
    String inventoryJson1 =
        "window.document.getElementsByClassName('ProfilePrivacyDropDown')[1].click()";
    String inventoryJson2 =
        "window.document.getElementsByClassName('contextMenuItem')[0].click()";
    String inventoryJson3 =
        "window.document.getElementsByClassName('ProfilePrivacyDropDown')[4].click()";
    _controller.future.then((controller) async {
      var ret = await controller.evaluateJavascript(js);
      logger.i('execJavascript: ' + js);
      var st = ret.toString();
      logger.i('execJavascript return: ' + st);
      if (st.length > 32 &&
          st.isNotEmpty &&
          js.contains(inventoryVisibilityJs)) {
        // json
        // ignore: unnecessary_string_escapes
        String temp =
            "{\strPersonaName\:\\\u591a\\u591a\\u5c14\\u65af\\u57fa\,\strCustomURL\:\ChanceDoor\,\strRealName\:\\\u7a0b\\u591a\,\strSummary\:\\\u672a\\u63d0\\u4f9b\\u4fe1\\u606f\\u3002\,\strAvatarHash\:\4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5\,\rtPersonaNameBannedUntil\:0,\rtProfileSummaryBannedUntil\:0,\rtAvatarBannedUntil\:0,\LocationData\:{\locCountry\:\China\,\locCountryCode\:\CN\,\locState\:\Zhejiang\,\locStateCode\:\02\,\locCity\:\Hangzhou\,\locCityCode\:10005},\ActiveTheme\:{\theme_id\:\\,\title\:\#ProfileTheme_Default\},\ProfilePreferences\:{\hide_profile_awards\:0},\rgAvailableThemes\:[{\theme_id\:\\,\title\:\#ProfileTheme_Default\},{\theme_id\:\Summer\,\title\:\#ProfileTheme_Summer\},{\theme_id\:\Midnight\,\title\:\#ProfileTheme_Midnight\},{\theme_id\:\Steel\,\title\:\#ProfileTheme_Steel\},{\theme_id\:\Cosmic\,\title\:\#ProfileTheme_Cosmic\},{\theme_id\:\DarkMode\,\title\:\#ProfileTheme_DarkMode\}],\rgGoldenProfileData\:[{\appid\:1017190,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2019\\/goldenprofile.css?v=MNHyDjqMV1IZ&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1195690,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2019\\/goldenprofile.css?v=Ht4u8Z9buI3J&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1223590,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2020\\/goldenprofile.css?v=6jh1wtBd4Fg8&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1263950,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/presige_frame_anim.png?v=2\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/gp_mini_profile_still.png?v=2\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/summer2020_golden_mini_profile_background.webm?v=2\}},{\appid\:1465660,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn2020goldenframe.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.png?v=1\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.webm?v=2\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.mp4?v=2\}},{\appid\:1492660,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2020\\/winterprofile.css?v=.TyR1Sa6ulX1s&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/avatar_frame.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.jpg?v=1\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.webm?v=3\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.mp4?v=3\}},{\appid\:1615900,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/goldenweek2021\\/goldenweekprofile.css?v=.vBkGYQT0D7CT&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/avatar_frame.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.jpg?v=2\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.webm?v=2\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.mp4?v=2\}}],\Privacy\:{\PrivacySettings\:{\PrivacyProfile\:3,\PrivacyInventory\:3,\PrivacyInventoryGifts\:1,\PrivacyOwnedGames\:2,\PrivacyPlaytime\:1,\PrivacyFriendsList\:3},\eCommentPermission\:1},\webapi_token\:\7eaab86608f269b8a7454ea82a9a8762\}";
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
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.of(context).pop("failed");
            }
          } else {
            var ret =
                await controller.runJavascriptReturningResult(inventoryJson1);
            Timer(const Duration(milliseconds: 200), () async {
              ret =
                  await controller.runJavascriptReturningResult(inventoryJson2);
              Timer(const Duration(milliseconds: 2000), () async {
                ret = await controller
                    .runJavascriptReturningResult(inventoryJson3);
                Timer(const Duration(milliseconds: 200), () async {
                  setState(() {
                    webViewVisible = true;
                  });
                  ret = await controller
                      .runJavascriptReturningResult(inventoryJson2);
                  toastInfo("设置成功");

                  bool rs = await modifyInventoryVisibility(3);
                  if (rs) {
                    Navigator.of(context).pop("refresh");
                  }
                });
              });
            });
          }
        } catch (e) {
          toastInfo("获取失败，请重试");
          Navigator.of(context).pop("failed");
        }
      } else {
        st = st.replaceAll("steamproxy.net", "steamcommunity.com");
        st = st.replaceAll("密钥: ", "");
        st = st.replaceAll("Key: ", "");
        if (st.isNotEmpty &&
            js.contains("window.document.querySelector(\"pre\").innerText")) {
          st = st.replaceAll("\"{", "{");
          st = st.replaceAll("}\"", "}");
          st = st.replaceAll("\\", "");
          PackAccountRegedit? tet =
              standardSerializers.fromJson(PackAccountRegedit.serializer, st);
          // 如果状态不是-1，跳转到我的页面
          if (tet?.data?.state != -1) {
            var _userModel = Provider.of<UserModel>(context, listen: false);
            Future<String?> token = getTokenCookie(dCookies, true);
            await persistCookieJar.saveFromResponse(
                Uri.parse(ApiConfig.baseURL), dCookies);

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
              final instance = getOpenapi().getLoginApi();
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
              st.length == 32 &&
              js.contains("bodyContents_ex")) {
            bool rs = await modifyApiKey(st);
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.pop(context);
            }

            // NavigatorUtils.replaceRoute(context, ApiKeyPageRoute(apiKey: st));
          }
          if (st.isNotEmpty && js.contains("trade_offer_access_url")) {
            bool rs = await modifyTradeUrl(st);
            if (rs) {
              Navigator.of(context).pop("refresh");
            } else {
              toastInfo("获取失败，请重试");
              Navigator.pop(context);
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
              backgroundColor: Colors.black,
              appBar: AppBar(
                  title: Text(Uri.decodeComponent(widget.title!)),
                  centerTitle: true,
                  backgroundColor: AppColors.appBackground),
              body: Visibility(
                visible: webViewVisible,
                maintainState: true,
                child: Stack(
                  children: [
                    WebView(
                      backgroundColor:
                          webViewVisible ? Colors.black : Colors.transparent,
                      initialUrl: Uri.decodeComponent(widget.url!),
                      initialCookies: widget.initialCookies ?? [],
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
                        bool isShow = true;
                        logger.i('onPageFinished:' + url);
                        final cm = WebviewCookieManager();
                        final gotCookies =
                            await cm.getCookies('https://steamcommunity.com');
                        // 保存到本地
                        SteamUtils.setSteamCookies(gotCookies);

                        bool setToken = false;
                        String js = "";
                        for (var item in gotCookies) {
                          // logger.i(item);
                          cookies += (item.name + '=' + item.value + '; ');
                        }

                        if (url ==
                            "https://steamcommunity.com/openid/login?from=need_steam_login") {
                          // TODO 需要准确返回，当url 完全等于login时，不执行任何js，登录成功后关闭当前页并抛出steamLoggedIn

                        }

                        if (url.startsWith(SteamLink.processLogin)) {
                          // 当用户未激活时，不setToken
                          // 其他时候需要setToken
                          js = 'window.document.querySelector("pre").innerText';
                        }
                        if (url.contains(
                            "https://steamcommunity.com/dev/registerkey")) {
                          setToken = true;
                          js =
                              'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                        }
                        // if (url.contains(SteamLink.apikey)) {
                        //   setToken = true;
                        //   js =
                        //       'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText';
                        // }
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
                          isShow = false;

                          js = inventoryVisibilityJs;
                        }
                        // TODO: 需要对个性化域名的用户进行兼容处理
                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/edit/settings")) {
                          setToken = true;
                          isShow = false;
                          js = inventoryVisibilityJs;
                        }
                        setState(() {
                          webViewVisible = isShow;
                        });
                        dCookies = await cm.getCookies(ApiConfig.baseURL);
                        getTokenCookie(dCookies, setToken);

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
