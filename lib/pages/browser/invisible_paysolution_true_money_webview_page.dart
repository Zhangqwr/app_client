import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/shadows.dart';
import 'package:cs2go_app/constants/webview_constants.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class InvisiblePaySolutionTrueMoneyWebViewPage extends StatefulWidget {
  const InvisiblePaySolutionTrueMoneyWebViewPage(
    @QueryParam("url") this.url, {
    Key? key,
  }) : super(key: key);

  final String? url;

  @override
  _InvisiblePaySolutionTrueMoneyWebViewPageState createState() =>
      _InvisiblePaySolutionTrueMoneyWebViewPageState();
}

const List<String> stepOneJSList = [
  "document.getElementsByName(\"email\")[0].value=\"test2@test.com\"",
  "document.getElementsByName(\"telno\")[0].value=\"1333333334\"",
  "document.getElementsByClassName(\"btn-maxwidth\")[0].click()"
];

const List<String> stepTwoJSList = [
  "document.getElementById(\"LiAliPayWeChatPay_Scrollbar\").click()",
  "document.getElementById(\"LiTrueWallet_Scrollbar\").click()",
  "document.getElementById(\"ctl00_main_TxtTrueWalletName\").value=\"csgo\"",
  "document.getElementById(\"ctl00_main_truewalletBTN\").click()"
];

const String stepThreeJS = "document.getElementById(\"otp\").value=\"csgo\"";
const String stepFourJS = "document.getElementById(\"otp\").value=\"csgo\"";
const String stepFiveJS = "document.getElementByName(\"otp_ref\").value";
const String stepSixJS = "href=\"/tmapi/tm/otp\"";
const String stepSevenJS = "document.getElementById(\"agreement\").click()";
const String stepEightJS = "document.getElementById(\"submitForm\").click()";

const String errorJS = "Payment Failed";


class _InvisiblePaySolutionTrueMoneyWebViewPageState
    extends State<InvisiblePaySolutionTrueMoneyWebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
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
      if (js == stepThreeJS) {
        /// 最终页面存在定时刷新，需要让其跳转到指定页面
        controller.loadUrl(Env.envConfig.webBaseUrl);
        Navigator.of(context).pop(st);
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
              backgroundColor: Colors.transparent,
              appBar: null,
              body: Visibility(
                visible: false,
                maintainState: true,
                child: Stack(
                  children: [
                    WebView(
                      backgroundColor: Colors.transparent,
                      javascriptMode: JavascriptMode.unrestricted,
                      allowsInlineMediaPlayback: true,
                      onWebViewCreated: (WebViewController webViewController) {
                        if (!mounted) {
                          return;
                        }
                        webViewController.loadUrl(widget.url!, headers: {
                          "User-Agent": WebViewConstants.steamUserAgent
                        });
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
                      onWebResourceError: (WebResourceError error) {
                        if (!mounted) {
                          return;
                        }

                        /// 忽略cancel类error
                        if (error.errorCode != -999) {
                          toastInfo(S.current.failedToGetPleaseTryAgain);
                          Navigator.of(context).pop("failed");
                        }
                      },
                      onPageFinished: (String url) async {
                        if (!mounted) {
                          return;
                        }
                        if (url
                            .startsWith(WebViewConstants.paySolutionEntrance)) {
                          for (int i = 0; i < stepOneJSList.length; i++) {
                            execJavascript(stepOneJSList[i], context);
                          }
                        } else if (url
                            .startsWith(WebViewConstants.paySolutionMainPage)) {
                          for (int i = 0; i < stepTwoJSList.length; i++) {
                            execJavascript(stepTwoJSList[i], context);
                          }
                        } else if (url
                            .startsWith(WebViewConstants.paySolutionQRCode)) {
                          execJavascript(stepThreeJS, context);
                        }
                      },
                      debuggingEnabled: true,
                      javascriptChannels: {
                        JavascriptChannel(
                            name: 'invoke',
                            onMessageReceived: (JavascriptMessage message) {})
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
