import 'dart:async';
import 'dart:convert';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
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
import '../main.dart';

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
final String inventoryVisibilityJs =
    "window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit').substr(window.document.getElementById('profile_edit_config').getAttribute('data-profile-edit').indexOf('PrivacyInventory')+18,1)";


Future<bool> modifyApiKey(String? apiKey) async {
  final api = getOpenapi().getAccountApi();
  try {
    Response<PackBool> resp = await api.modifySteamApi( updateSteamApiKey: UpdateSteamApiKey( (b) => b
      ..apiKey = apiKey
    ), );
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return true;
    }
  } catch (e) {
    print(e);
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
    print(e);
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

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition.
    if (d.Device.isAndroid) {
      WebView.platform = SurfaceAndroidWebView();
    }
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
      if(st.length > 0 && js.contains("window.document.querySelector(\"pre\").innerText")){
        // 解析JSON
        // {\"code\":0,\"msg\":\"OK\",\"data\":{\"id\":30,\"create_time\":\"2022-03-02 04:31:59\",\"mod...
        String testJson = "{\"code\":0,\"msg\":\"OK\",\"data\":{\"receiver_name\":null,\"lock_end_date\":\"2022-03-01 10:35:42\",\"real_name\":null,\"cash_account\":null,\"phone_number\":null,\"steam_id\":\"76561198260390578\",\"state\":-1,\"wechat_open_id\":null,\"steam_avatar_url\":\"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5.jpg\",\"trade_passwd\":null,\"verify_remark\":null,\"email\":null,\"passwd\":null,\"verify_state\":0,\"id\":21,\"modify_time\":\"2022-03-01 10:35:42\",\"avatar_url\":\"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5.jpg\",\"steam_create_time\":\"2022-03-01 10:35:42\",\"cash_name\":null,\"steam_trade_url\":null,\"freeze_balance\":0.0,\"steam_api_key\":null,\"steam_name\":\"多多尔斯基\",\"cash_balance\":0.0,\"balance\":0.0,\"receiver_account\":null,\"id_card\":null,\"nickname\":\"多多尔斯基\",\"create_time\":\"2022-03-01 10:35:42\",\"steam_hash\":\"123\"}}";
        testJson = testJson.replaceAll("\"","'");
        // dynamic accountInfoData = json.decode(testJson);
        // {"code":0,"msg":"OK","data":{"receiver_name":null,"lock_end_date":"2022-03-01 10:35:42","real_name":null,"cash_account":null,"phone_number":null,"steam_id":"76561198260390578","state":-1,"wechat_open_id":null,"steam_avatar_url":"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5.jpg","trade_passwd":null,"verify_remark":null,"email":null,"passwd":null,"verify_state":0,"id":21,"modify_time":"2022-03-01 10:35:42","avatar_url":"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5.jpg","steam_create_time":"2022-03-01 10:35:42","cash_name":null,"steam_trade_url":null,"freeze_balance":0.0,"steam_api_key":null,"steam_name":"多多尔斯基","cash_balance":0.0,"balance":0.0,"receiver_account":null,"id_card":null,"nickname":"多多尔斯基","create_time":"2022-03-01 10:35:42","steam_hash":"123"}}
        // "{\"code\":0,\"msg\":\"OK\",\"data\":{\"id\":30,\"create_time\":\"2022-03-02 04:31:59\",\"modify_time\":\"2022-03-02 04:31:59\",\"balance\":0.0,\"cash_balance\":0.0,\"freeze_balance\":0.0,\"email\":null,\"nickname\":\"多多尔斯基\",\"phone_number\":null,\"avatar_url\":\"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5_full.jpg\",\"steam_name\":\"多多尔斯基\",\"steam_avatar_url\":\"https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/4c/4c9743af7f5ab4cc9e91636cc80a2f34bf8760a5_full.jpg\",\"steam_trade_url\":null,\"steam_api_key\":null,\"steam_create_time\":\"2015-11-14 18:51:26\",\"cash_account\":null,\"cash_name\":null,\"verify_state\":0,\"verify_remark\":null,\"state\":-1,\"lock_end_date\":\"2022-03-02 04:31:59\",\"wechat_open_id\":null,\"steam_hash\":\"Z0FBQUFBQmlIdmk1Wm8tNDVTY2E3Mlc0WnBWT1R0OUEycUJpZXMtSzg1bnRSYmNRZWNPdUlmN0V1M25GbEFkSWJ1U3NWNW8zRGpsN1hIRmoycDJITWNSbW9hdjFmbmE4QjdqYzhJUG95dWFEY2IxaUhhWkRtMDg9\"}}"
        st = st.replaceAll("\"{","{");
        st = st.replaceAll("}\"","}");
        st = st.replaceAll("\\","");
        PackAccountRegedit? tet = standardSerializers.fromJson(PackAccountRegedit.serializer, st);
        // Navigator.pop(context);
        // 如果状态不是-1，跳转到我的页面
        if(tet?.data?.state!=-1){
          var _userModel = Provider.of<UserModel>(context,listen:false);
          // PackAccountRegedit 转 Account
          Account? user = await _userModel.refreshUserInfoWithNotLogin();
          if(user!=null){
            context.router.popUntilRoot();
          }else{
            toastInfo("账号异常，请联系客服");
          }

        }else{
          NavigatorUtils.replaceRoute(context, SignUpPageRoute(accountInfo: tet));
        }

      }else{
        st = st.replaceAll("\"", "");
        if (st.length > 0 && js.contains("bodyContents_ex")) {

          bool rs = await modifyApiKey(st);
          if(rs){
            Navigator.of(context).pop("refresh");
          }else{
            toastInfo("获取失败，请重试");
            Navigator.pop(context);
          }

          // NavigatorUtils.replaceRoute(context, ApiKeyPageRoute(apiKey: st));
        }
        if (st.length > 0 && js.contains("trade_offer_access_url")) {
          bool rs = await modifyTradeUrl(st);
          if(rs){
            Navigator.of(context).pop("refresh");
          }else{
            toastInfo("获取失败，请重试");
            Navigator.pop(context);
          }
        }
        if (st.length > 0 && js.contains(inventoryVisibilityJs)) {
          // 1：私密 2：仅限好友3:公开
          // TODO: Account增加公开状态更新
          // bool rs = await modifyTradeUrl(st);
            Navigator.of(context).pop(st);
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
                      final cm = WebviewCookieManager();
                      final gotCookies = await cm
                          .getCookies('https://steamcommunity.com');
                      var cookies = "";
                      for (var item in gotCookies) {
                        // logger.i(item);
                        cookies += (item.name + '=' + item.value + '; ');
                      }

                      String? token = null;
                      final dCookies = await cm
                          .getCookies('https://durian.test.vs-n.cn');
                      for (int i = 0; i < dCookies.length ; i ++){
                        var c = dCookies[i];
                        logger.i("cookie : ${c.name} ${c.value} ${c.domain}");
                        if (dCookies[i].name == "Authorization"){
                          token = dCookies[i].value;
                          break;
                        }
                      }
                      Map<String, dynamic>? header =  (token==null) ?   {} :  {"Authorization":token};

                      final instance = getOpenapi().getMeApi();
                      instance.uploadCookies(
                          cookiesRequest:
                          CookiesRequest((c) => c..data = cookies),
                        headers:header
                      );

                      if (url
                          .startsWith("https://durian.test.vs-n.cn/api/login/steam/processlogin") || url
                          .startsWith("http://durian.test.vs-n.cn/api/login/steam/processlogin")) {
                        execJavascript(
                            'window.document.querySelector("pre").innerText',
                            // 'document.documentElement.outerHTML',
                            // 'window.document.querySelector("#bodyContents_ex > p:nth-child(2)")',
                            context);


                        await persistCookieJar.saveFromResponse( Uri.parse('https://durian.test.vs-n.cn'), dCookies );



                        /// 更新用户信息
                        Provider.of<UserModel>(context,listen: false).refreshUserInfo(token:token);
                        // Navigator.pop(context);
                        // NavigatorUtils.replaceRoute(context, MyselfRoute());
                        setState(() {

                        });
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
                      if (url.startsWith(
                          "https://steamcommunity.com/profiles/") &&
                          url.endsWith("/edit/settings")) {
                        execJavascript(
                            inventoryVisibilityJs,
                            context);
                      }
                      // TODO: 需要对个性化域名的用户进行兼容处理
                      if (url.startsWith(
                          "https://steamcommunity.com/id/") &&
                          url.endsWith("/edit/settings")) {
                        execJavascript(
                            inventoryVisibilityJs,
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
