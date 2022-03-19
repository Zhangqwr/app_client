import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_trade_state.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/device_utils.dart' as d;
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../api/api_config.dart';
import '../../utils/screen.dart';

class SteamSettingPage extends StatefulWidget {
  const SteamSettingPage({Key? key}) : super(key: key);

  @override
  _SteamSettingPageState createState() => _SteamSettingPageState();
}

//边框样式
OutlineInputBorder _outlineInputBorder = const OutlineInputBorder(
  gapPadding: 0,
  borderSide: BorderSide(
    color: AppColors.greyBlock,
  ),
);

var greyInputDecoration = InputDecoration(
  //重点，必须设置为true，fillColor才有效

  isCollapsed: true,

  filled: true,

  fillColor: AppColors.greyBlock,

  //背景颜色，必须结合filled: true,才有效

  // //obscureText: true,//密码模式

  enabledBorder: _outlineInputBorder,

  disabledBorder: _outlineInputBorder,

  focusedBorder: _outlineInputBorder,

  focusedErrorBorder: _outlineInputBorder,

  errorBorder: _outlineInputBorder,

  //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度

  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),

//内容内边距，影响高度

  border: _outlineInputBorder,

//边框，一般下面的几个边框一起设置

//keyboardType: TextInputType.number, //键盘类型
);

// String? get_key_value_from_url(String url,String key,{bool caseSensitive=true}){
//   String? token;
//   params = urlparse.urlparse(url).query
//   if case_sensitive:
//   return urlparse.parse_qs(params)[key][0]
//   else:
//   return CaseInsensitiveDict(urlparse.parse_qs(params))[key][0]
//   token =
//   return token;
// }

void postRequestFunction() async {
  String baseUrl = 'https://steamcommunity.com';
  String url = baseUrl + '/tradeoffer/new/send';
  String session_id = "";
  String cookiesStr = "";

  List<WebViewCookie>? cookies = SteamUtils.getSteamCookies();
  for (int i = 0; i < cookies.length; i++) {
    var a = cookies[i];
    if (a.name == "sessionid") {
      session_id = a.value;
    }
    cookiesStr += a.name + "=" + a.value + ";";
  }
  String receiver_trade_offer_url =
      "https://steamcommunity.com/tradeoffer/new/?partner=389950989&token=rEhiByXd";

  String token = "rEhiByXd";
  String partner_steam_id = "76561198350216717";
  String trade_offer_create_params = "{'trade_offer_access_token': token}";
  String message = "cs2go发起交易";

  /// 1. 拼接header
  ///
  Map<String, dynamic> headers = <String, dynamic>{
    'Referer': receiver_trade_offer_url,
    'Origin': baseUrl,
    'User-Agent':
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 11_0_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/87.0.4280.67 Safari/537.36',
    'Accept-Language': 'zh-CN,zh;q=0.9,en;q=0.8,zh-TW;q=0.7',
    'Accept-Encoding': '',
    'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
    'Cookie': cookiesStr
  };

  /// 2. 拼接cookies
  /// 3. 拼接data
  FormData formData = FormData.fromMap({
    "sessionid": session_id,
    "serverid": 1,
    "partner": partner_steam_id,
    "tradeoffermessage": message,
    "json_tradeoffer":
        '{"newversion":true,"version":2,"me":{"assets":[],"currency":[],"ready":false},"them":{"assets":[{"appid":730,"contextid":"2","amount":1,"assetid":"25052720945"}],"currency":[],"ready":false}}',
    "trade_offer_create_params": trade_offer_create_params,
    "captcha": '',
  });

  ///创建Dio

  Dio dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    headers: headers,
    contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
    connectTimeout: 10000,
    receiveTimeout: 10000,
  ));

  ///发送 FormData:
  ///发起 post 请求 如这里的注册用户信息
  Response response = await dio.post(url, data: formData);
  String result = response.data.toString();
  Flog("result:" + result);
}

Future<SteamSummary?> getSteamSummary() async {
  Openapi a = Openapi(
      dio: Dio(BaseOptions(
        baseUrl: d.Device.isWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
        connectTimeout: 10000,
        receiveTimeout: 10000,
      )),
      basePathOverride:
          d.Device.isWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
      interceptors: [cookieManager]);
  final api = a.getSteamInventoryApi();

  try {
    Response<PackSteamSummary> resp = await api.getSteamSummary();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!;
    }
    if (resp.statusCode == 200 && resp.data!.code != 0) {
      toastInfo(resp.data!.msg!);
    }
  } catch (e) {
    toastInfo(e.toString());
  }

  return null;
}

class _SteamSettingPageState extends State<SteamSettingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  List<bool> loadings = [false, false, false];
  bool isBusy = false;
  int currentStage = 0;
  int maxRetry = 0;
  Timer? countdownTimer;
  List<WebViewCookie>? initialCookies;

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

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

  Future<void> triggerManualGetSetting(UserModel _userModel, int index) async {
    String title = Uri.encodeComponent("STEAM");
    setState(() {
      loadings[index] = true;
    });
    String url2 = "";
    String? token = await _userModel.getToken();
    switch (index) {
      case 0:
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy';
        url2 = Uri.encodeComponent(url);
        break;
      case 1:
        url2 = Uri.encodeComponent('https://steamcommunity.com/dev/apikey');
        break;
      case 2:
        url2 = Uri.encodeComponent('https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/edit/settings');
        break;
      default:
        break;
    }
    if (currentStage > 2 && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = -1;
      });
    }
    setState(() {
      initialCookies = SteamUtils.getSteamCookies();
    });

    Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false, // set to false
          pageBuilder: (_, __, ___) =>
              WebViewPage(token, title, url2, initialCookies),
        )).then((data) async {
      if (data == 'refresh') {
        Account? user = await _userModel.refreshUserInfoWithNotLogin();
        if (user != null) {
          setState(() {
            loadings[index] = false;
            currentStage = index + 1;
            initialCookies = SteamUtils.getSteamCookies();
          });
        }
      } else if (data == 'failed') {
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
        });
      } else if (data == 'eligibilityCheck') {
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
        });
      } else if (data == 'needSteamLogin') {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = -1;
          initialCookies = SteamUtils.getFakedSteamCookies();
        });
        toastInfo("Steam登录已过期，请重新登录");
        var cookieManager = CookieManager();
        cookieManager.clearCookies();
        NavigatorUtils.push(
          context,
          WebViewPageRoute(
              title: title,
              url: SteamLink.steamWebLogin,
              token: null,
              initialCookies: initialCookies),
        );
      }
    });
  }

  Future<void> triggerGetSetting(UserModel _userModel, int index) async {
    String title = Uri.encodeComponent("STEAM");
    setState(() {
      loadings[index] = true;
    });
    String url2 = "";
    String? token = await _userModel.getToken();
    switch (index) {
      case 0:
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy';
        url2 = Uri.encodeComponent(url);
        break;
      case 1:
        url2 = Uri.encodeComponent('https://steamcommunity.com/dev/apikey');
        break;
      case 2:
        url2 = Uri.encodeComponent('https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/edit/settings');
        break;
      default:
        break;
    }
    if (currentStage > 2 && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = -1;
      });
    }
    setState(() {
      initialCookies = SteamUtils.getSteamCookies();
    });

    Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false, // set to false
          pageBuilder: (_, __, ___) =>
              InvisibleWebViewPage(token, title, url2, initialCookies),
        )).then((data) async {
      if (data == 'refresh') {
        Account? user = await _userModel.refreshUserInfoWithNotLogin();
        if (user != null) {
          setState(() {
            loadings[index] = false;
            currentStage = index + 1;
            initialCookies = SteamUtils.getSteamCookies();
          });
        }
      } else if (data == 'failed') {
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
        });
      } else if (data == 'eligibilityCheck') {
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
        });
      } else if (data == 'needSteamLogin') {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = -1;
          initialCookies = SteamUtils.getFakedSteamCookies();
        });
        toastInfo("Steam登录已过期，请重新登录");
        var cookieManager = CookieManager();
        cookieManager.clearCookies();
        NavigatorUtils.push(
          context,
          WebViewPageRoute(
              title: title,
              url: SteamLink.steamWebLogin,
              token: null,
              initialCookies: initialCookies),
        );
      }
    });
  }

  List<Widget> getVisibilityComponents(UserModel userModel) {
    final fontSize = duSetFontSize(24);
    List<Widget> components = [];
    components.add(Text(
      "Steam 库存公开：",
      style: TextStyle(color: AppColors.fromHex('#585865'), fontSize: fontSize),
    ));
    components.add(
      TextButton(
        style: ButtonStyle(
            foregroundColor: MaterialStateProperty.all(AppColors.primaryBtn)),
        onPressed: () async {
          triggerManualGetSetting(userModel, 2);
        },
        child: const Text(
          '前往公开>>',
          style: TextStyle(
            fontSize: 10,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
    bool isPublic = (userModel.user!.steamInventoryVisibility != null &&
        userModel.user!.steamInventoryVisibility == 3);
    if (isPublic) {
      components.add(Text("已公开",
          style: TextStyle(color: AppColors.okGreen, fontSize: fontSize)));
      components.add(Expanded(child: Container()));
      components.add(IconFont(IconNames.icon_select,
          color: "#50CAA4", size: duSetFontSize(25)));
    } else {
      components.add(Container(
          margin: EdgeInsets.only(right: 15.w),
          child: Text("未公开",
              style:
                  TextStyle(color: AppColors.alarmRed, fontSize: fontSize))));
      components.add(Expanded(
        child: Container(),
      ));
      components.add(
        loadings[2]
            ? SizedBox(
                width: 22.w,
                height: 22.w,
                //默认 指示器
                child: const CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.primaryBtn))
            : Container(
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                    border:
                        Border.all(color: AppColors.primaryYellow, width: 1)),
                child: BtnCustomWidget(
                    padding:
                        const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                    backgroundColor: Colors.transparent,
                    title: '设置公开',
                    titleColor: AppColors.primaryYellow,
                    titleSize: fontSize,
                    onPressed: () async {
                      triggerGetSetting(userModel, 2);
                    }),
              ),
      );
    }

    return components;
  }

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);

    return Column(
      children: <Widget>[
        Container(
            margin: EdgeInsets.only(top: 20.h),
            child: Column(children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    "Steam 交易链接:",
                    style: TextStyle(
                        color: AppColors.fromHex('#585865'),
                        fontSize: duSetFontSize(24)),
                  ),
                  TextButton(
                    style: ButtonStyle(
                        foregroundColor:
                            MaterialStateProperty.all(AppColors.primaryBtn)),
                    onPressed: () async {
                      triggerManualGetSetting(_userModel, 0);
                    },
                    child: const Text(
                      '前往获取>>',
                      style: TextStyle(
                        fontSize: 10,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  loadings[0]
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          //默认 指示器
                          child: const CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primaryBtn))
                      : (_userModel.user!.steamTradeUrl != null &&
                              _userModel.user!.steamTradeUrl != "")
                          ? IconFont(IconNames.icon_select,
                              color: "#50CAA4", size: duSetFontSize(25))
                          : TextButton(
                              style: ButtonStyle(
                                  shape: MaterialStateProperty.all(
                                      RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.w),
                                  )),
                                  side: MaterialStateProperty.all(
                                      const BorderSide(
                                    color: AppColors.primaryBtn,
                                  )),
                                  foregroundColor: MaterialStateProperty.all(
                                      AppColors.primaryBtn)),
                              onPressed: () async {
                                triggerGetSetting(_userModel, 0);
                              },
                              child: const Text('获取'),
                            ),
                ],
              ),
              const SizedBox(
                height: 13,
              ),
              TextField(
                  readOnly: true,
                  style: TextStyle(
                      color: AppColors.darkerText, fontSize: duSetFontSize(24)),
                  controller: TextEditingController(
                      text: _userModel.user!.steamTradeUrl),
                  decoration: greyInputDecoration),
            ])),
        Container(
            margin: EdgeInsets.only(top: 50.h),
            child: Column(children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    "Steam API KEY",
                    style: TextStyle(
                        color: AppColors.fromHex('#585865'),
                        fontSize: duSetFontSize(24)),
                  ),
                  TextButton(
                    style: ButtonStyle(
                        foregroundColor:
                            MaterialStateProperty.all(AppColors.primaryBtn)),
                    onPressed: () async {
                      triggerManualGetSetting(_userModel, 1);
                    },
                    child: const Text(
                      '前往获取>>',
                      style: TextStyle(
                        fontSize: 10,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  loadings[1]
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          //默认 指示器
                          child: const CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primaryBtn))
                      : (_userModel.user!.steamApiKey != null &&
                              _userModel.user!.steamApiKey != "")
                          ? IconFont(IconNames.icon_select,
                              color: "#50CAA4", size: duSetFontSize(25))
                          : TextButton(
                              style: ButtonStyle(
                                  shape: MaterialStateProperty.all(
                                      RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.w),
                                  )),
                                  side: MaterialStateProperty.all(
                                      const BorderSide(
                                    color: AppColors.primaryBtn,
                                  )),
                                  foregroundColor: MaterialStateProperty.all(
                                      AppColors.primaryBtn)),
                              onPressed: () async {
                                triggerGetSetting(_userModel, 1);
                              },
                              child: const Text('获取'),
                            ),
                ],
              ),
              const SizedBox(
                height: 13,
              ),
              TextField(
                  obscureText: true,
                  readOnly: true,
                  style: TextStyle(
                      color: AppColors.darkerText, fontSize: duSetFontSize(24)),
                  controller:
                      TextEditingController(text: _userModel.user!.steamApiKey),
                  decoration: greyInputDecoration),
            ])),
        Container(
            margin: EdgeInsets.only(top: 20.h),
            child: Text(
              "需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。",
              style: TextStyle(
                  color: AppColors.fromHex('#8F8F8F'),
                  fontSize: duSetFontSize(22)),
            )),
        Container(
            margin: EdgeInsets.only(top: 30.h),
            child: Column(children: <Widget>[
              Row(children: getVisibilityComponents(_userModel)),
            ])),
        Container(
            margin: EdgeInsets.only(top: 30.h),
            child: Text(
                "1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）\n2.steam账号需绑定令牌，并超过7天",
                style: TextStyle(
                    color: AppColors.fromHex('#8F8F8F'),
                    fontSize: duSetFontSize(22)))),
        Container(
            padding: const EdgeInsets.only(top: 12),
            alignment: Alignment.centerLeft,
            child: Text("也请您注意请勿乱点击外展链接，防止API KEY被劫持",
                style: TextStyle(
                    color: AppColors.fromHex('#F43040'),
                    fontSize: duSetFontSize(22)))),
      ],
    );
  }

  void doCheck(UserModel _userModel) {
    var settingStatusReady = [
      (_userModel.user!.steamTradeUrl != null &&
          _userModel.user!.steamTradeUrl != ""),
      (_userModel.user!.steamApiKey != null &&
          _userModel.user!.steamApiKey != ""),
      (_userModel.user!.steamInventoryVisibility != null &&
          _userModel.user!.steamInventoryVisibility == 3)
    ];
    if (currentStage >= 0 &&
        !settingStatusReady[currentStage] &&
        !loadings[0] &&
        !loadings[1] &&
        !loadings[2]) {
      triggerGetSetting(_userModel, currentStage);
    } else {
      setState(() {
        currentStage++;
      });
    }
    if ((currentStage < 0 || currentStage > 2) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = context.read<UserModel>();

    return WillPopScope(
      child: Scaffold(
        backgroundColor: Colors.white,
        key: scaffoldKey,
        appBar: AppBar(
          title: const Text("Steam设置"),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: buildBody(context, model),
      ),
      onWillPop: () async {
        context.showLoading();
        try {
          await model.refreshUserInfo();
          context.hideLoading();
          return true;
        } catch (_) {
          context.hideLoading();
          return true;
        }
      },
    );
  }

  ImageProvider avatarUrl(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  Widget buildBody(BuildContext context, UserModel user) {
    return SafeArea(
      child: Column(
        children: [
          /// 提示信息
          Container(
            alignment: Alignment.center,
            color: Colors.black,
            height: 30,
            child: const Text(
              "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                /// 基本信息
                Container(
                  color: AppColors.settingCardBackground,
                  height: 90,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimens.gap15,
                      vertical: Dimens.gap10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        /// 头像
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: const Color(0x7FFFFFFF), width: 3),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(3)),
                          ),
                          child: ClipRRect(
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: avatarUrl(user.avatar),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: Dimens.gap8,
                        ),

                        /// 详细信息
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    user.showName,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  ),
                                  Text(
                                    "(steam注册时间：" +
                                        (user.user?.steamCreateTime != null
                                            ? user.user!.steamCreateTime!
                                                .toLocal()
                                                .formattedByYYYYMMDD
                                            : '---') +
                                        ")",
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 9),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "steam id：" + (user.user?.steamId ?? '--'),
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 9),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  user.user?.steamInventoryVisibility == 3 &&
                                          user.user?.steamApiKey != null &&
                                          user.user?.steamTradeUrl != null
                                      ? const SteamTradeState(
                                          type: SteamTradeStateType.normal)
                                      : const SteamTradeState(
                                          type: SteamTradeStateType.error),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // 交易链接、API KEY等表单信息

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20),
                  child: buildFormWidget(context),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 30),
            child: Column(
              children: <Widget>[
                BtnCustomWidget(
                    title: '一键获取',
                    titleSize: duSetFontSize(28),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    radius: 6,
                    titleFontWeight: fontWeightMedium,
                    onPressed: () async {
                      // 测试前端发报价，直接Dio post
                      postRequestFunction();

                      // getSteamSummary();
                      // 对三个设置按顺序轮流判断进行抓取
                      // isBusy = loadings[0] || loadings[1] || loadings[2];
                      // if (!isBusy) {
                      //   // 循环检测当前环节，直到环节结束
                      //   doCheck(user);
                      //   countdownTimer =
                      //       Timer.periodic(const Duration(seconds: 3), (timer) {
                      //     doCheck(user);
                      //   });
                      // }
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
