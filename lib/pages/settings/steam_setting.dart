import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_trade_state.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/extension_context_loading.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../api/api_config.dart';
import '../../utils/screen.dart';
import '../../widgets/net_image.dart';

/// Steam设置页面
class SteamSettingPage extends StatefulWidget with AppbarBuilder {
  const SteamSettingPage({Key? key}) : super(key: key);

  @override
  _SteamSettingPageState createState() => _SteamSettingPageState();
}

//边框样式
OutlineInputBorder _outlineInputBorder = const OutlineInputBorder(
  gapPadding: 0,
  borderSide: BorderSide(
    color: AppColors.textFieldBackground,
  ),
);

var greyInputDecoration = InputDecoration(
  //重点，必须设置为true，fillColor才有效

  isCollapsed: true,

  filled: true,

  fillColor: AppColors.textFieldBackground,

  //背景颜色，必须结合filled: true,才有效

  // //obscureText: true,//密码模式
  //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度

  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),

//内容内边距，影响高度

  border: _outlineInputBorder,
  focusedBorder: _outlineInputBorder,
  disabledBorder: _outlineInputBorder,
  enabledBorder: _outlineInputBorder,
  errorBorder: _outlineInputBorder,
  focusedErrorBorder: _outlineInputBorder,

//边框，一般下面的几个边框一起设置

//keyboardType: TextInputType.number, //键盘类型
);

Future<SteamSummary?> getSteamSummary() async {
  Openapi a = Openapi(
      dio: Dio(BaseOptions(
        baseUrl: kIsWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
        connectTimeout: 10000,
        receiveTimeout: 10000,
      )),
      basePathOverride: kIsWeb ? ApiConfig.webBaseURL : ApiConfig.baseURL,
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
    toastInfo(e.asErrorString());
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
  void initState() {
    super.initState();
    EventTrackerSetting.enterSteamSettingPage();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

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

  Future<void> triggerManualGetSetting(UserModel _userModel, int index) async {
    String title = Uri.encodeComponent("STEAM");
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
      } else if (data.toString().startsWith("needSteamLogin")) {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = -1;
          initialCookies = SteamUtils.getFakedSteamCookies();
        });
        String msg = data.toString().split(":")[1];
        switch (msg) {
          case "error001":
            toastInfo(S.of(context).wrongSteamAccountError);
            break;
          case "error002":
            toastInfo(S.of(context).steamCookieExpiredError);
            break;
          default:
            break;
        }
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
      } else if (data.toString().startsWith("needSteamLogin")) {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = -1;
          initialCookies = SteamUtils.getFakedSteamCookies();
        });
        String msg = data.toString().split(":")[1];
        switch (msg) {
          case "error001":
            toastInfo(S.of(context).wrongSteamAccountError);
            break;
          case "error002":
            toastInfo(S.of(context).steamCookieExpiredError);
            break;
          default:
            break;
        }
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
    components.add(Container(
        alignment: Alignment.centerLeft,
        height: 50.h,
        child: Text(
          S.current.inventoryDisclosureSteam,
          style: TextStyle(color: AppColors.color333, fontSize: fontSize),
        )));
    components.add(
      TextButton(
        style: ButtonStyle(
            foregroundColor:
                MaterialStateProperty.all(AppColors.primaryYellow)),
        onPressed: () async {
          triggerManualGetSetting(userModel, 2);
        },
        child: Text(
          '${S.current.goToPublic}>>',
          style: const TextStyle(
            fontSize: 10,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
    bool isPublic = (userModel.user!.steamInventoryVisibility != null &&
        userModel.user!.steamInventoryVisibility == 3);
    if (isPublic) {
      components.add(Text(S.current.published,
          style: TextStyle(color: AppColors.okGreen, fontSize: fontSize)));
      components.add(Expanded(child: Container()));
      components.add(IconFont(IconNames.icon_complete,
          color: AppColors.okGreenStr, size: duSetFontSize(25)));
    } else {
      components.add(Container(
          margin: EdgeInsets.only(right: 15.w),
          child: Text(S.current.unpublished,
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
                    strokeWidth: 2, color: AppColors.primaryYellow))
            : Container(
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                    border:
                        Border.all(color: AppColors.primaryYellow, width: 1)),
                child: BtnCustomWidget(
                    padding:
                        const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                    backgroundColor: Colors.transparent,
                    title: S.current.settingPublic,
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
        Column(children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                  alignment: Alignment.centerLeft,
                  height: 50.h,
                  child: Text(
                    "${S.current.tradeUrlSteam}：",
                    style: TextStyle(
                        color: AppColors.color333, fontSize: duSetFontSize(24)),
                  )),
              TextButton(
                style: ButtonStyle(
                    foregroundColor:
                        MaterialStateProperty.all(AppColors.primaryYellow)),
                onPressed: () async {
                  triggerManualGetSetting(_userModel, 0);
                },
                child: Text(
                  '${S.current.goToGet}>>',
                  style: const TextStyle(
                    fontSize: 12,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              Expanded(child: Container()),
              loadings[0]
                  ? Container(
                      width: 50.h,
                      height: 50.h,
                      margin: const EdgeInsets.only(right: 5),
                      constraints: BoxConstraints.expand(
                        width: 22.w,
                        height: 22.w,
                      ),
                      child: const CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.primaryYellow))
                  : (_userModel.user!.steamTradeUrl != null &&
                          _userModel.user!.steamTradeUrl != "")
                      ? IconFont(IconNames.icon_complete,
                          color: AppColors.okGreenStr, size: duSetFontSize(25))
                      : TextButton(
                          style: ButtonStyle(
                              shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.w),
                              )),
                              side: MaterialStateProperty.all(const BorderSide(
                                color: AppColors.primaryYellow,
                              )),
                              foregroundColor: MaterialStateProperty.all(
                                  AppColors.primaryYellow)),
                          onPressed: () async {
                            triggerGetSetting(_userModel, 0);
                          },
                          child: Text(S.current.obtain),
                        ),
            ],
          ),
          TextField(
              readOnly: true,
              style: TextStyle(
                  color: AppColors.darkerText, fontSize: duSetFontSize(24)),
              controller:
                  TextEditingController(text: _userModel.user!.steamTradeUrl),
              decoration: greyInputDecoration),
        ]),
        Container(
            margin: EdgeInsets.only(top: 10.h),
            child: Column(children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                      alignment: Alignment.centerLeft,
                      height: 50.h,
                      child: Text(
                        "Steam API KEY",
                        style: TextStyle(
                            color: AppColors.color333,
                            fontSize: duSetFontSize(24)),
                      )),
                  TextButton(
                    style: ButtonStyle(
                        foregroundColor:
                            MaterialStateProperty.all(AppColors.primaryYellow)),
                    onPressed: () async {
                      triggerManualGetSetting(_userModel, 1);
                    },
                    child: Text(
                      '${S.current.goToGet}>>',
                      style: const TextStyle(
                        fontSize: 12,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  loadings[1]
                      ? Container(
                          width: 50.h,
                          height: 50.h,
                          margin: const EdgeInsets.only(right: 5),
                          constraints: BoxConstraints.expand(
                            width: 22.w,
                            height: 22.w,
                          ),
                          child: const CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primaryYellow))
                      : (_userModel.user!.steamApiKey != null &&
                              _userModel.user!.steamApiKey != "")
                          ? IconFont(IconNames.icon_complete,
                              color: AppColors.okGreenStr,
                              size: duSetFontSize(25))
                          : TextButton(
                              style: ButtonStyle(
                                  shape: MaterialStateProperty.all(
                                      RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.w),
                                  )),
                                  side: MaterialStateProperty.all(
                                      const BorderSide(
                                    color: AppColors.primaryYellow,
                                  )),
                                  foregroundColor: MaterialStateProperty.all(
                                      AppColors.primaryYellow)),
                              onPressed: () async {
                                triggerGetSetting(_userModel, 1);
                              },
                              child: const Text('获取'),
                            ),
                ],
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
            margin: EdgeInsets.only(top: 10.h),
            child: Text(
              S.current.getApiKeyReasonTips,
              style: TextStyle(
                  color: AppColors.color999, fontSize: duSetFontSize(22)),
            )),
        Container(
            margin: EdgeInsets.only(top: 20.h),
            child: Column(children: <Widget>[
              Row(children: getVisibilityComponents(_userModel)),
            ])),
        Container(
            margin: EdgeInsets.only(top: 10.h),
            child: Text(
                "${S.current.getSteamInfoRemindFirst}\n${S.current.getSteamInfoRemindSecond}",
                style: TextStyle(
                    color: AppColors.color999, fontSize: duSetFontSize(22)))),
        Container(
            padding: const EdgeInsets.only(top: 10),
            alignment: Alignment.centerLeft,
            child: Text(S.current.getSteamInfoRemindHighlight,
                style: TextStyle(
                    color: AppColors.alarmRed, fontSize: duSetFontSize(22)))),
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
        appBar:
            widget.buildAppbar(context, S.current.mineMenuItemTitleSteamSet),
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
            child: Text(
              S.current.bindSteamHadProblemRemind,
              style: const TextStyle(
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
                                const BorderRadius.all(Radius.circular(10)),
                          ),
                          child: ClipRRect(
                            child: SizedBox(
                              width: 70,
                              height: 70,
                              child: NetImage(
                                fit: BoxFit.cover,
                                placeholder: Assets.images.my.defaultAvatar,
                                url: user.avatar,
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
                                    "(${S.current.registrationTimeSteam}" +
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
                                    "Steam id：" + (user.user?.steamId ?? '--'),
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
                    title: S.current.oneKeySet,
                    titleSize: duSetFontSize(28),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    radius: 6,
                    titleFontWeight: fontWeightMedium,
                    onPressed: () async {
                      // getSteamSummary();
                      // 对三个设置按顺序轮流判断进行抓取
                      isBusy = loadings[0] || loadings[1] || loadings[2];
                      if (!isBusy) {
                        // 循环检测当前环节，直到环节结束
                        doCheck(user);
                        countdownTimer =
                            Timer.periodic(const Duration(seconds: 3), (timer) {
                          doCheck(user);
                        });
                      }
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
