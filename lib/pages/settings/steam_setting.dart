import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/extensions/build_context.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/invisible_steam_webview_page.dart';
import 'package:cs2go_app/pages/browser/steam_webview_page.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_setting_form_title.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_trade_state.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_marquee.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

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
  Openapi a = BaseNetWork.instance.openapiLongTime;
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
  List<bool> settingStatusReady = [false, false, false];
  bool isBusy = false;
  int currentStage = 0;
  int maxRetry = 0;
  Timer? countdownTimer;
  List<WebViewCookie>? initialCookies;
  late final steamApiKeyController =
      TextEditingController(text: defaultUserModel.user!.steamApiKey);
  late final steamTradeLinkController =
      TextEditingController(text: defaultUserModel.user!.steamTradeUrl);

  /// 更新交易链接
  _updateTradeOfferUrl() async {
    if (steamTradeLinkController.text.isEmpty) {
      toastInfo(S.current.pleaseInputURTradeUrl);
      return;
    }
    context.showLoading();
    try {
      Response<PackBool> resp =
          await BaseNetWork.instance.openapi.getAccountApi().modifyTradeUrl(
                updateTradeURL: UpdateTradeURL(
                  (b) => b..tradeUrl = steamTradeLinkController.text,
                ),
              );
      context.hideLoading();
      toastInfo(resp.data?.data == true
          ? S.current.success
          : resp.data?.msg ?? S.current.unknownError);
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
    }
  }

  /// 更新Api key
  _updateApiKey() async {
    if (steamApiKeyController.text.isEmpty) {
      toastInfo(S.current.pleaseInputApiKey);
      return;
    }
    context.showLoading();
    try {
      Response<PackBool> resp =
          await BaseNetWork.instance.openapi.getAccountApi().modifySteamApi(
                updateSteamApiKey: UpdateSteamApiKey(
                  (b) => b..apiKey = steamApiKeyController.text,
                ),
              );
      context.hideLoading();
      toastInfo(resp.data?.data == true
          ? S.current.success
          : resp.data?.msg ?? S.current.unknownError);
    } catch (e) {
      context.hideLoading();
      toastInfo(e.asErrorString());
    }
  }

  @override
  void initState() {
    super.initState();
    defaultUserModel.refreshUserInfo();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    countdownTimer = null;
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
    String? token = (await MyCookie.authorizationCookie())?.value;
    switch (index) {
      case 0:
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy';
        url2 = Uri.encodeFull(url);
        break;
      case 1:
        url2 = Uri.encodeFull('https://steamcommunity.com/dev/apikey');
        break;
      case 2:
        url2 = Uri.encodeFull('https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/edit/settings');
        break;
      default:
        break;
    }
    if (kIsWeb) {
      Log.d("steam setting $url2");
      NavigatorUtils.push(context, BrowserPageRoute(url: url2));
      return;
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
              SteamWebViewPage(token, title, url2, initialCookies),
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
          SteamWebViewPageRoute(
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
    String? token = (await MyCookie.authorizationCookie())?.value;
    switch (index) {
      case 0:
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy#trade_offer_access_url';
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
              InvisibleSteamWebViewPage(token, title, url2, initialCookies),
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
          SteamWebViewPageRoute(
              title: title,
              url: SteamLink.steamWebLogin,
              token: null,
              initialCookies: initialCookies),
        );
      }
    });
  }

  InputDecoration _webInputInputDecoration({required String hintText}) {
    final border = OutlineInputBorder(
      gapPadding: 0,
      borderSide: BorderSide(
        color: AppColors.primaryYellow,
      ),
    );
    return InputDecoration(
      hintText: hintText,
      //重点，必须设置为true，fillColor才有效
      isCollapsed: true,
      filled: true,
      fillColor: AppColors.colorFFF,
      //背景颜色，必须结合filled: true,才有效

      // //obscureText: true,//密码模式
      //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      border: border,
      focusedBorder: border,
      disabledBorder: border,
      enabledBorder: border,
      errorBorder: border,
      focusedErrorBorder: border,
    );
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
            fontSize: 12,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
    components.add(const Spacer());
    if (!kIsWeb) {
      bool isPublic = (userModel.user!.steamInventoryVisibility != null &&
          userModel.user!.steamInventoryVisibility == 3);
      if (isPublic) {
        components.add(
          Text(
            S.current.published,
            style: TextStyle(color: AppColors.okGreen, fontSize: fontSize),
          ),
        );
      } else {
        components.add(
          Text(S.current.unpublished,
              style: TextStyle(color: AppColors.alarmRed, fontSize: fontSize)),
        );
      }
      if (loadings[2]) {
        components.add(
          SizedBox(
            width: 22.w,
            height: 22.w,
            //默认 指示器
            child: const CircularProgressIndicator(
                strokeWidth: 2, color: AppColors.primaryYellow),
          ),
        );
      }
    }
    return components;
  }

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context) {
    final user = context.read<UserModel>();

    return Column(
      children: <Widget>[
        Column(children: <Widget>[
          SteamSettingFormTitle(
            title: '${S.current.tradeUrlSteam}：',
            loadingState: loadings[0]
                ? SteamMsgLoadingState.loading
                : user.steamTradeUrlIsEffective
                    ? SteamMsgLoadingState.success
                    : SteamMsgLoadingState.none,
            onPressedManualGet: () async {
              triggerManualGetSetting(user, 0);
            },
            onPressedAutoGet: () async {
              triggerGetSetting(user, 0);
            },
            onSave: _updateTradeOfferUrl,
          ),
          if (kIsWeb)
            TextField(
              style: TextStyle(
                  color: AppColors.darkerText, fontSize: duSetFontSize(24)),
              controller: steamTradeLinkController,
              decoration: _webInputInputDecoration(
                  hintText: S.current.pleaseInputURTradeUrl),
            )
          else
            TextField(
              readOnly: true,
              style: TextStyle(
                  color: AppColors.darkerText, fontSize: duSetFontSize(24)),
              controller: steamTradeLinkController,
              decoration: greyInputDecoration,
            ),
        ]),
        Container(
            margin: EdgeInsets.only(top: 36.h),
            child: Column(children: <Widget>[
              SteamSettingFormTitle(
                title: 'Steam API KEY：',
                loadingState: loadings[1]
                    ? SteamMsgLoadingState.loading
                    : user.steamApiKeyIsEffective
                        ? SteamMsgLoadingState.success
                        : SteamMsgLoadingState.none,
                onPressedManualGet: () async {
                  triggerManualGetSetting(user, 1);
                },
                onPressedAutoGet: () async {
                  triggerGetSetting(user, 1);
                },
                onSave: _updateApiKey,
              ),
              if (kIsWeb)
                TextField(
                  obscureText: true,
                  style: TextStyle(
                      color: AppColors.darkerText, fontSize: duSetFontSize(24)),
                  controller: steamApiKeyController,
                  decoration: _webInputInputDecoration(
                      hintText: S.current.pleaseInputApiKey),
                )
              else
                TextField(
                  obscureText: true,
                  readOnly: true,
                  style: TextStyle(
                      color: AppColors.darkerText, fontSize: duSetFontSize(24)),
                  controller: steamApiKeyController,
                  decoration: greyInputDecoration,
                ),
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
          child: Row(children: getVisibilityComponents(user)),
        ),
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
    if (currentStage >= 0 &&
        currentStage < 3 &&
        !settingStatusReady[currentStage] &&
        !loadings[0] &&
        !loadings[1] &&
        !loadings[2]) {
      triggerGetSetting(_userModel, currentStage);
    } else if (mounted) {
      setState(() {
        currentStage++;
      });
    }
    if ((currentStage < 0 || currentStage > 2) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      if (mounted) {
        setState(() {
          currentStage = 0;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      key: scaffoldKey,
      appBar: widget.buildAppbar(context, S.current.mineMenuItemTitleSteamSet),
      body: Consumer<UserModel>(builder: (context, model, child) {
        return buildBody(context, model);
      }),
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
          CustomMarqueeWidget(
            showText: S.current.bindSteamHadProblemRemind,
          ),
          Expanded(
            child: ListView(
              children: [
                /// 基本信息
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: Assets.images.steamSettingHeader.toImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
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
                          width: 70,
                          height: 70,
                          child: ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(7)),
                            child: SizedBox(
                              width: 70,
                              height: 70,
                              child: NetImage(
                                fit: BoxFit.cover,
                                placeholder: Assets
                                    .images.my.defaultAvatar.toImageProvider,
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    user.showName,
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              Text(
                                "(${S.current.registrationTimeSteam}" +
                                    (user.user?.steamCreateTime != null
                                        ? user.user!.steamCreateTime!
                                            .formattedByYYYYMMDD
                                        : '---') +
                                    ")",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Row(
                                children: [
                                  Text(
                                    "Steam id：" + (user.user?.steamId ?? '--'),
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 9),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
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
          if (!kIsWeb)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 30),
              child: Column(
                children: <Widget>[
                  BtnCustomWidget(
                      title: kIsWeb ? S.current.save : S.current.oneKeySet,
                      titleColor: AppColors.colorFFF,
                      titleSize: duSetFontSize(28),
                      height: 40,
                      radius: 6,
                      titleFontWeight: fontWeightMedium,
                      onPressed: () async {
                        // 对三个设置按顺序轮流判断进行抓取
                        isBusy = loadings[0] || loadings[1] || loadings[2];
                        if (!isBusy) {
                          var currentSettingStatusReady = [
                            (user.user!.steamTradeUrl != null &&
                                user.user!.steamTradeUrl != ""),
                            (user.user!.steamApiKey != null &&
                                user.user!.steamApiKey != ""),
                            (user.user!.steamInventoryVisibility != null &&
                                user.user!.steamInventoryVisibility == 3)
                          ];
                          int tempCurrentStage = (!currentSettingStatusReady[0])
                              ? 0
                              : (!currentSettingStatusReady[1])
                                  ? 1
                                  : (!currentSettingStatusReady[2])
                                      ? 2
                                      : 0;
                          setState(() {
                            settingStatusReady = currentSettingStatusReady;
                            currentStage = tempCurrentStage;
                          });

                          // 循环检测当前环节，直到环节结束
                          doCheck(user);
                          countdownTimer = Timer.periodic(
                              const Duration(seconds: 3), (timer) {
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
