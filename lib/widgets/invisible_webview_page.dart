import 'dart:async';
import 'dart:collection';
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
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:convert' as convert;

import '../main.dart';

class InvisibleWebViewPage extends StatefulWidget {
  const InvisibleWebViewPage(
    @QueryParam("token") this.token,
    @QueryParam("title") this.title,
    @QueryParam("url") this.url,
    @QueryParam("initialCookies") this.initialCookies,{
    Key? key,
  }) : super(key: key);

  final String? token;
  final String? title;
  final String? url;
  final List<WebViewCookie>? initialCookies;

  @override
  _InvisibleWebViewPageState createState() => _InvisibleWebViewPageState();
}
// TODO： 不准，个人资料公开状态也要判断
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
      var ret = await controller.runJavascriptReturningResult(js);
      logger.i('execJavascript: ' + js);
      var st = ret.toString();
      logger.i('execJavascript return: ' + st);
      if (st.length>10 && st.isNotEmpty && js.contains(inventoryVisibilityJs)) {
        // json
        String temp = "{\strPersonaName\:\\\u591a\\u591a\\u5c14\\u65af\\u57fa\,\strCustomURL\:\ChanceDoor\,\strRealName\:\\\u7a0b\\u591a\,\strSummary\:\\\u672a\\u63d0\\u4f9b\\u4fe1\\u606f\\u3002\,\strAvatarHash\:\4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5\,\rtPersonaNameBannedUntil\:0,\rtProfileSummaryBannedUntil\:0,\rtAvatarBannedUntil\:0,\LocationData\:{\locCountry\:\China\,\locCountryCode\:\CN\,\locState\:\Zhejiang\,\locStateCode\:\02\,\locCity\:\Hangzhou\,\locCityCode\:10005},\ActiveTheme\:{\theme_id\:\\,\title\:\#ProfileTheme_Default\},\ProfilePreferences\:{\hide_profile_awards\:0},\rgAvailableThemes\:[{\theme_id\:\\,\title\:\#ProfileTheme_Default\},{\theme_id\:\Summer\,\title\:\#ProfileTheme_Summer\},{\theme_id\:\Midnight\,\title\:\#ProfileTheme_Midnight\},{\theme_id\:\Steel\,\title\:\#ProfileTheme_Steel\},{\theme_id\:\Cosmic\,\title\:\#ProfileTheme_Cosmic\},{\theme_id\:\DarkMode\,\title\:\#ProfileTheme_DarkMode\}],\rgGoldenProfileData\:[{\appid\:1017190,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2019\\/goldenprofile.css?v=MNHyDjqMV1IZ&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1195690,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2019\\/goldenprofile.css?v=Ht4u8Z9buI3J&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1223590,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2020\\/goldenprofile.css?v=6jh1wtBd4Fg8&l=schinese&_cdn=cloudflare\,\frame_url\:null,\miniprofile_background\:null,\miniprofile_movie\:null},{\appid\:1263950,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/presige_frame_anim.png?v=2\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/gp_mini_profile_still.png?v=2\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/summer2020_golden_mini_profile_background.webm?v=2\}},{\appid\:1465660,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn2020goldenframe.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.png?v=1\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.webm?v=2\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.mp4?v=2\}},{\appid\:1492660,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2020\\/winterprofile.css?v=.TyR1Sa6ulX1s&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/avatar_frame.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.jpg?v=1\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.webm?v=3\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.mp4?v=3\}},{\appid\:1615900,\css_url\:\https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/goldenweek2021\\/goldenweekprofile.css?v=.vBkGYQT0D7CT&_cdn=cloudflare\,\frame_url\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/avatar_frame.png?v=1\,\miniprofile_background\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.jpg?v=2\,\miniprofile_movie\:{\video\\/webm\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.webm?v=2\,\video\\/mp4\:\https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.mp4?v=2\}}],\Privacy\:{\PrivacySettings\:{\PrivacyProfile\:3,\PrivacyInventory\:3,\PrivacyInventoryGifts\:1,\PrivacyOwnedGames\:2,\PrivacyPlaytime\:1,\PrivacyFriendsList\:3},\eCommentPermission\:1},\webapi_token\:\7eaab86608f269b8a7454ea82a9a8762\}";
        st = st.replaceAll("\\\"", "\"");
        st = st.replaceAll("\"{", "{");
        st = st.replaceAll("}\"", "}");
        HashMap<String,String> json = convert.jsonDecode(st);
        int totalPrivacy = json["Privacy"]["PrivacySettings"]["PrivacyProfile"];
        // 1：私密 2：仅限好友3:公开
        // "{\"strPersonaName\":\"\\u591a\\u591a\\u5c14\\u65af\\u57fa\",\"strCustomURL\":\"ChanceDoor\",\"strRealName\":\"\\u7a0b\\u591a\",\"strSummary\":\"\\u672a\\u63d0\\u4f9b\\u4fe1\\u606f\\u3002\",\"strAvatarHash\":\"4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5\",\"rtPersonaNameBannedUntil\":0,\"rtProfileSummaryBannedUntil\":0,\"rtAvatarBannedUntil\":0,\"LocationData\":{\"locCountry\":\"China\",\"locCountryCode\":\"CN\",\"locState\":\"Zhejiang\",\"locStateCode\":\"02\",\"locCity\":\"Hangzhou\",\"locCityCode\":10005},\"ActiveTheme\":{\"theme_id\":\"\",\"title\":\"#ProfileTheme_Default\"},\"ProfilePreferences\":{\"hide_profile_awards\":0},\"rgAvailableThemes\":[{\"theme_id\":\"\",\"title\":\"#ProfileTheme_Default\"},{\"theme_id\":\"Summer\",\"title\":\"#ProfileTheme_Summer\"},{\"theme_id\":\"Midnight\",\"title\":\"#ProfileTheme_Midnight\"},{\"theme_id\":\"Steel\",\"title\":\"#ProfileTheme_Steel\"},{\"theme_id\":\"Cosmic\",\"title\":\"#ProfileTheme_Cosmic\"},{\"theme_id\":\"DarkMode\",\"title\":\"#ProfileTheme_DarkMode\"}],\"rgGoldenProfileData\":[{\"appid\":1017190,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2019\\/goldenprofile.css?v=MNHyDjqMV1IZ&l=schinese&_cdn=cloudflare\",\"frame_url\":null,\"miniprofile_background\":null,\"miniprofile_movie\":null},{\"appid\":1195690,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2019\\/goldenprofile.css?v=Ht4u8Z9buI3J&l=schinese&_cdn=cloudflare\",\"frame_url\":null,\"miniprofile_background\":null,\"miniprofile_movie\":null},{\"appid\":1223590,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/lny2020\\/goldenprofile.css?v=6jh1wtBd4Fg8&l=schinese&_cdn=cloudflare\",\"frame_url\":null,\"miniprofile_background\":null,\"miniprofile_movie\":null},{\"appid\":1263950,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\",\"frame_url\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/presige_frame_anim.png?v=2\",\"miniprofile_background\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/gp_mini_profile_still.png?v=2\",\"miniprofile_movie\":{\"video\\/webm\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/rewardsseason1\\/goldenprofile\\/summer2020_golden_mini_profile_background.webm?v=2\"}},{\"appid\":1465660,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/rewardsseason1\\/goldenprofile.css?v=.xVjuuVRtFd6T&_cdn=cloudflare\",\"frame_url\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn2020goldenframe.png?v=1\",\"miniprofile_background\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.png?v=1\",\"miniprofile_movie\":{\"video\\/webm\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.webm?v=2\",\"video\\/mp4\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/autumn2020\\/autumn_2020_seasonal_mini_profile_bg.mp4?v=2\"}},{\"appid\":1492660,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/winter2020\\/winterprofile.css?v=.TyR1Sa6ulX1s&_cdn=cloudflare\",\"frame_url\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/avatar_frame.png?v=1\",\"miniprofile_background\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.jpg?v=1\",\"miniprofile_movie\":{\"video\\/webm\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.webm?v=3\",\"video\\/mp4\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/winter2020\\/miniprofile_snow.mp4?v=3\"}},{\"appid\":1615900,\"css_url\":\"https:\\/\\/community.cloudflare.steamstatic.com\\/public\\/css\\/promo\\/goldenweek2021\\/goldenweekprofile.css?v=.vBkGYQT0D7CT&_cdn=cloudflare\",\"frame_url\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/avatar_frame.png?v=1\",\"miniprofile_background\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.jpg?v=2\",\"miniprofile_movie\":{\"video\\/webm\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.webm?v=2\",\"video\\/mp4\":\"https:\\/\\/cdn.cloudflare.steamstatic.com\\/steamcommunity\\/public\\/assets\\/goldenweek2021\\/miniprofile_gw.mp4?v=2\"}}],\"Privacy\":{\"PrivacySettings\":{\"PrivacyProfile\":3,\"PrivacyInventory\":3,\"PrivacyInventoryGifts\":1,\"PrivacyOwnedGames\":2,\"PrivacyPlaytime\":1,\"PrivacyFriendsList\":3},\"eCommentPermission\":1},\"webapi_token\":\"7eaab86608f269b8a7454ea82a9a8762\"}"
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

      }else{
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
          // Navigator.pop(context);
          // 如果状态不是-1，跳转到我的页面
          if (tet?.data?.state != -1) {
            var _userModel = Provider.of<UserModel>(context, listen: false);
            // PackAccountRegedit 转 Account
            Future<String?> token = getTokenCookie(dCookies, true);
            await persistCookieJar.saveFromResponse(
                Uri.parse(ApiConfig.baseURL), dCookies ?? []);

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
          if (st.isNotEmpty && js.contains("trade_offer_access_url")) {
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
                        String js = "";
                        // 如果重定向到登陆界面，即steam登录失效，则用可见webview替换，指向登陆地址,登录成功后关闭可见webview，
                        // 透明webview自动跳转并获取应该获取的值
                        if(url.startsWith("https://steamcommunity.com/login/home")){
                          Navigator.of(context).pop("needSteamLogin");
                          return ;
                        }
                        // execJavascript('window.document.body.innerHTML');
                        final cm = WebviewCookieManager();
                        final gotCookies =
                            await cm.getCookies('https://steamcommunity.com');

                        // 保存到本地
                        SteamUtils.setSteamCookies(gotCookies);

                        bool setToken = false;
                        for (var item in gotCookies) {
                          // logger.i(item);
                          cookies += (item.name + '=' + item.value + '; ');
                        }

                        if (url.startsWith(SteamLink.processLogin)) {
                          // 当用户未激活时，不setToken
                          // 其他时候需要setToken
                          js = 'window.document.querySelector("pre").innerText';
                        }
                        if (url.contains(SteamLink.apikey)) {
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

                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/edit/settings")) {
                          setToken = true;
                          js = inventoryVisibilityJs;
                        }
                        dCookies = await cm.getCookies(ApiConfig.baseURL);
                        getTokenCookie(dCookies, setToken);
                        if(js.isNotEmpty){
                          execJavascript(js, context);
                        }else{
                          toastInfo("获取失败，请重试");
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
