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
  _InvisiblePaySolutionWebViewPageState createState() => _InvisiblePaySolutionWebViewPageState();
}

const String inventoryVisibilityJs =
    "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit')";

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

class _InvisiblePaySolutionWebViewPageState extends State<InvisiblePaySolutionWebViewPage> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();
  int _progressValue = 0;
  static Logger logger = Logger();
  var cookies = "";
  List<Cookie>? dCookies;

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
      logger.i('execJavascript: ' + js);
      var st = ret.toString();
      logger.i('execJavascript return: ' + st);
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

      } catch (e) {
        toastInfo(S.current.failedToGetPleaseTryAgain);
        Navigator.of(context).pop("failed");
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
              backgroundColor:Colors.transparent,
              appBar: null,
              body: Visibility(
                visible: false,
                maintainState: true,
                child: Stack(
                  children: [
                    WebView(
                      backgroundColor: Colors.transparent,
                      initialCookies: widget.initialCookies ?? [],
                      javascriptMode: JavascriptMode.unrestricted,
                      allowsInlineMediaPlayback: true,
                      onWebViewCreated: (WebViewController webViewController) {
                        String url = "";
                        url = Uri.decodeComponent(widget.url!);
                        if (widget.initialCookies != null) {
                          final cm = WebviewCookieManager();
                          String cookies = "";
                          List<Cookie> c = [];
                          for (int i = 0;
                              i < widget.initialCookies!.length;
                              i++) {
                            WebViewCookie a = widget.initialCookies![i];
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
                        setState(() {
                          _progressValue = progress;
                        });
                      },
                      onWebResourceError: (WebResourceError error) {
                        logger.i('error:' +
                            error.description.toString());
                        toastInfo(S.current.failedToGetPleaseTryAgain);
                        Navigator.of(context).pop("failed");
                      },
                      onPageFinished: (String url) async {
                        logger.i('onPageFinished:' + url);
                        var _userModel =
                            Provider.of<UserModel>(context, listen: false);
                        Account? user = _userModel.user;
                        String js = "";
                        if (url.startsWith("https://steamcommunity.com/id/") &&
                            url.endsWith("/edit/settings")) {
                          js = inventoryVisibilityJs;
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
