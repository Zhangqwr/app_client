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

class InvisiblePaySolutionWebViewPage extends StatefulWidget {
  const InvisiblePaySolutionWebViewPage(
    @QueryParam("url") this.url, {
    Key? key,
  }) : super(key: key);

  final String? url;

  @override
  _InvisiblePaySolutionWebViewPageState createState() =>
      _InvisiblePaySolutionWebViewPageState();
}

const List<String> stepOneJSList = [
  "document.getElementsByName(\"email\")[0].value=\"test2@test.com\"",
  "document.getElementsByName(\"telno\")[0].value=\"1333333334\"",
  "document.getElementsByClassName(\"btn-maxwidth\")[0].click()"
];

const List<String> stepTwoJSList = [
  "document.getElementById(\"LiPromptPay_Scrollbar\").click()",
  "document.getElementById(\"ctl00_main_TxtPromptPayName\").value=\"csgo\"",
  "document.getElementById(\"ctl00_main_BtnPromptPaySubmit\").click()"
];

const String stepThreeJS = "document.getElementById(\"ctl00_main_imgQR\").src";

class _InvisiblePaySolutionWebViewPageState
    extends State<InvisiblePaySolutionWebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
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
      logger.i('execJavascript return: ' + st);
      if (js == stepThreeJS) {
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
                        webViewController.loadUrl(widget.url!, headers: {
                          "User-Agent":
                              "Mozilla/5.0 (iPhone; CPU iPhone OS 15_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148"
                        });
                        _controller.complete(webViewController);
                      },
                      onProgress: (int progress) {
                        setState(() {
                          _progressValue = progress;
                        });
                      },
                      onWebResourceError: (WebResourceError error) {
                        logger.i('error:' + error.description.toString());
                        toastInfo(S.current.failedToGetPleaseTryAgain);
                        Navigator.of(context).pop("failed");
                      },
                      onPageFinished: (String url) async {
                        logger.i('onPageFinished:' + url);
                        if (url.startsWith("https://pay.sn/cs2go/")) {
                          for (int i = 0; i < stepOneJSList.length; i++) {
                            execJavascript(stepOneJSList[i], context);
                          }
                        } else if (url.startsWith(
                            "https://www.thaiepay.com/payment/payment.aspx")) {
                          for (int i = 0; i < stepTwoJSList.length; i++) {
                            execJavascript(stepTwoJSList[i], context);
                          }
                        } else if (url.startsWith(
                            "https://www.thaiepay.com/payment/qrcode.aspx")) {
                          execJavascript(stepThreeJS, context);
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
                        backgroundColor: AppColors.alarmRed,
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
