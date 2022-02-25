import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatefulWidget {
  WebViewPage(
    @QueryParam("title") this.title,
    @QueryParam("url") this.url, {
    Key? key,
  }) : super(key: key);

  final String? title;
  final String? url;

  @override
  _WebViewPageState createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
    if (d.Device.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
  }

  Future<String> modifySteamBind(String steamId) async {
    final api = getOpenapi().getAccountApi();
    try {
      Response<PackBool> resp = await api.modifySteamBind(
        updateSteamAccount: UpdateSteamAccount((b) => b..steamId = steamId),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return "";
      }
      if (resp.statusCode == 200 && resp.data!.code != 0) {
        return resp.data!.msg!;
      }
    } catch (e) {
      print(e);
    }
    return "修改交易链接失败";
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
      st = st.replaceAll("\"", "");
      if (st.length > 0 && js.contains("bodyContents_ex")) {
        Navigator.pop(context);
        NavigatorUtils.replaceRoute(context, ApiKeyPageRoute(apiKey: st));
      }
      if (st.length > 0 && js.contains("trade_offer_access_url")) {
        Navigator.pop(context);
        NavigatorUtils.replaceRoute(context, TradeURLPageRoute(url: st));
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
              appBar: AppBar(
                title: Text(Uri.decodeComponent(widget.title!)),
                centerTitle: true,
                backgroundColor: AppColors.appBackground,
              ),
              body: Stack(
                children: [
                  WebView(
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
                      final cookieManager = WebviewCookieManager();
                      final gotCookies = await cookieManager
                          .getCookies('https://steamcommunity.com');
                      var cookies = "";
                      for (var item in gotCookies) {
                        logger.i(item);
                        cookies += (item.name + '=' + item.value + '; ');
                      }
                      final instance = getOpenapi().getMeApi();
                      instance.uploadCookies(
                          cookiesRequest:
                              CookiesRequest((c) => c..data = cookies));

                      if (url
                          .startsWith("https://steamcommunity.com/profiles")) {
                        toastInfo(url);
                      }

                      if (url.startsWith(
                              "https://steamcommunity.com/profiles") &&
                          url.length <= 70) {
                        String steamId = url.replaceAll(
                            "https://steamcommunity.com/profiles/", "");
                        steamId = steamId.replaceAll("/badgges", "");
                        var ret = await modifySteamBind(steamId);
                        toastInfo("steamid: " + steamId + " " + ret);

                        /// 更新用户信息
                        Provider.of<UserModel>(context, listen: false)
                            .refreshUserInfo();

                        Navigator.pop(context);
                        NavigatorUtils.replaceRoute(context, MyselfRoute());
                      }
                      // TODO: 需删除，临时测试用
                      if (url.startsWith(
                              "https://steamcommunity.com/id/ChanceDoor") &&
                          !url.startsWith(
                              "https://steamcommunity.com/id/ChanceDoor/tradeoffers/privacy")) {
                        String steamId = "76561198260390578";
                        var ret = await modifySteamBind(steamId);
                        toastInfo("steamid: " + steamId + " " + ret);

                        /// 更新用户信息
                        Provider.of<UserModel>(context, listen: false)
                            .refreshUserInfo();

                        Navigator.pop(context);
                        NavigatorUtils.replaceRoute(context, MyselfRoute());
                      }

                      if (url
                          .contains("https://steamcommunity.com/dev/apikey")) {
                        execJavascript(
                            'window.document.getElementById("bodyContents_ex").querySelectorAll("p")[0].innerText',
                            // 'window.document.querySelector("#bodyContents_ex > p:nth-child(2)")',
                            context);
                      }
                      if (url.contains(
                          "https://steamcommunity.com/tradeoffer/new/?partner")) {
                        execJavascript(
                            'window.document.getElementById("trade_offer_access_url").value',
                            context);
                      }
                      if (url.startsWith("https://steamproxy.net/profiles/") &&
                          url.endsWith("/tradeoffers/privacy")) {
                        execJavascript(
                            'window.document.getElementById("trade_offer_access_url").value',
                            context);
                      }

                      if (url.startsWith(
                              "https://steamcommunity.com/profiles/") &&
                          url.endsWith("/tradeoffers/privacy")) {
                        execJavascript(
                            'window.document.getElementById("trade_offer_access_url").value',
                            context);
                      }
                      if (url.startsWith(
                              "https://steamcommunity.com/id/ChanceDoor/") &&
                          url.endsWith("/tradeoffers/privacy")) {
                        execJavascript(
                            'window.document.getElementById("trade_offer_access_url").value',
                            context);
                      }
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
          );
        });
  }
}
