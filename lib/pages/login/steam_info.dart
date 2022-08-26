import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/cookie_jar.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/dialogs/skip_steam_settings_dialog.dart';
import 'package:cs2go_app/events/trade_flow_study_end_event.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/invisible_steam_webview_page.dart';
import 'package:cs2go_app/pages/browser/steam_webview_page.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SteamInfoPage extends StatefulWidget {
  const SteamInfoPage({Key? key}) : super(key: key);

  @override
  _SteamInfoPageState createState() => _SteamInfoPageState();
}

//边框样式
OutlineInputBorder _outlineInputBorder = const OutlineInputBorder(
  gapPadding: 0,
  borderSide: BorderSide(
    color: AppColors.greyBlock,
  ),
);

var greyInputDecoration = InputDecoration(
  fillColor: AppColors.greyBlock,
  //背景颜色，必须结合filled: true,才有效
  filled: true,
  //重点，必须设置为true，fillColor才有效
  isCollapsed: true,
  //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
  //内容内边距，影响高度
  border: _outlineInputBorder,
  //边框，一般下面的几个边框一起设置
  //keyboardType: TextInputType.number, //键盘类型
  //obscureText: true,//密码模式
  focusedBorder: _outlineInputBorder,
  enabledBorder: _outlineInputBorder,
  disabledBorder: _outlineInputBorder,
  focusedErrorBorder: _outlineInputBorder,
  errorBorder: _outlineInputBorder,
);

class _SteamInfoPageState extends State<SteamInfoPage>
    with SingleTickerProviderStateMixin {
  final double baseTextSize = duSetFontSize(32); // 输入框文字

  List<bool> loadings = [false, false, false];
  bool isBusy = false;
  int currentStage = 0;
  Timer? countdownTimer;
  bool initialed = false;
  bool completed = false;
  List<bool> needManualSettings = [false, false, false];
  List<WebViewCookie>? initialCookies;
  final fontSize = duSetFontSize(24);

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 250), () {
      _checkIfCompleted();
    });
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    countdownTimer = null;
    super.dispose();
  }

  Future<void> triggerManualGetSetting(UserModel userModel, int index) async {
    String title = Uri.encodeComponent("${S.current.loginOrRegister}CS2GO");
    String url2 = "";
    String? token = (await MyCookie.authorizationCookie())?.value;
    switch (index) {
      case 0:
        String url =
            'https://steamcommunity.com/profiles/${userModel.user!.steamId}/tradeoffers/privacy';
        url2 = Uri.encodeComponent(url);
        break;
      // case 1:
      //   url2 = Uri.encodeComponent('https://steamcommunity.com/dev/apikey');
      //   break;
      case 1:
        url2 = Uri.encodeComponent(
            'https://steamcommunity.com/profiles/${userModel.user!.steamId}/edit/settings');
        break;
      default:
        break;
    }
    if (currentStage > 2 && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = 0;
      });
    }
    setState(() {
      initialCookies = SteamUtils.getSteamCookies();
    });

    NavigatorUtils.push(
            context,
            SteamWebViewPageRoute(
                token: token,
                title: title,
                url: url2,
                initialCookies: initialCookies))
        .then((data) async {
      if (data == 'refresh') {
        Account? user = await userModel.refreshUserInfoWithNotLogin();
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
          currentStage = 0;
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
      _checkIfCompleted();
    });
  }

  /// 获取最新的交易链接
  String? getSteamTradeUrl(UserModel userModel) {
    return userModel.user?.steamTradeUrl;
  }

  /// 交易链接是否有效
  bool steamTradeUrlIsEffective() {
    final steamTradeUrl = getSteamTradeUrl(defaultUserModel);
    return steamTradeUrl != null && steamTradeUrl.isNotEmpty;
  }

  /// 获取最新的API KEY
  String? getSteamApiKey(UserModel userModel) {
    return userModel.user?.steamApiKey;
  }

  /// 最新的API KEY是否有效
  bool steamApiKeyIsEffective() {
    final steamApiKey = getSteamApiKey(defaultUserModel);
    return steamApiKey != null && steamApiKey.isNotEmpty;
  }

  /// 获取最新的库存公开状态
  int? getSteamInventoryVisibility(UserModel userModel) {
    return userModel.user?.steamInventoryVisibility;
  }

  /// 最新的库存公开状态是否有效
  bool steamInventoryVisibilityIsEffective() {
    final steamInventoryVisibility =
        getSteamInventoryVisibility(defaultUserModel);
    return steamInventoryVisibility != null && steamInventoryVisibility == 3;
  }

  /// 检查整个流程是否完成了
  _checkIfCompleted() {
    if (steamTradeUrlIsEffective() &&
        // steamApiKeyIsEffective() &&
        steamInventoryVisibilityIsEffective()) {
      setState(() {
        completed = true;
      });
      onlineShop();
    }
  }

  /// 若设置都完成，自动开启店铺。自动开启店铺无需让用户知晓
  onlineShop() async {
    try {
      await BaseNetWork.instance.openapi.getAccountApi().modifySeller(
          sellerParams: SellerParams((s) {
        s.flag = 3;
      }));
    } catch (e) {
      Log.d('自动开启店铺失效');
    }
  }

  Future<void> triggerGetSetting(UserModel userModel, int index) async {
    String title = Uri.encodeComponent("${S.current.loginOrRegister}CS2GO");
    setState(() {
      loadings[index] = true;
      isBusy = true;
    });
    String url2 = "";
    String? token = (await MyCookie.authorizationCookie())?.value;
    switch (index) {
      case 0:
        String url =
            'https://steamcommunity.com/profiles/${userModel.user!.steamId}/tradeoffers/privacy';
        url2 = Uri.encodeComponent(url);
        break;
      // case 1:
      //   url2 = Uri.encodeComponent(SteamLink.apikey);
      //   break;
      case 1:
        url2 = Uri.encodeComponent(
            'https://steamcommunity.com/profiles/${userModel.user!.steamId}/edit/settings');
        break;
      default:
        break;
    }
    if ((currentStage < 0 || currentStage > 1) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = 0;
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
        Account? user = await userModel.refreshUserInfoWithNotLogin();
        if (user != null) {
          if (countdownTimer == null) {
            setState(() {
              isBusy = false;
            });
          }
          setState(() {
            loadings[index] = false;
            currentStage = index + 1;
            needManualSettings[index] = false;
            initialCookies = SteamUtils.getSteamCookies();
          });
        }
      } else if (data == 'failed' || data == 'eligibilityCheck') {
        if (countdownTimer == null) {
          setState(() {
            isBusy = false;
          });
        }
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
          needManualSettings[index] = true;
        });
      } else if (data.toString().startsWith('needSteamLogin')) {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = 0;
          isBusy = false;
          needManualSettings[index] = false;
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

        // _userModel.logout();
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
      _checkIfCompleted();
    });
  }

  Future<void> settingAndGet(UserModel _userModel, int index) async {
    String? token = (await MyCookie.authorizationCookie())?.value;
    String title = Uri.encodeComponent(S.current.loginOrRegister + "CS2GO");
    String url2 = "";
    setState(() {
      loadings[index] = true;
      isBusy = true;
    });
    switch (index) {
      case 0:
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy';
        url2 = Uri.encodeComponent(url);
        break;
      // case 1:
      //   url2 = Uri.encodeComponent(SteamLink.apikey);
      //   break;
      case 1:
        url2 = Uri.encodeComponent('https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/edit/settings');
        break;
      default:
        break;
    }
    Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false, // set to false
          pageBuilder: (_, __, ___) => SteamWebViewPage(
              token, title, url2, SteamUtils.getSteamCookies()),
        )).then((data) async {
      // 返回时再次尝试获取
      if (data == "retry") {
        triggerGetSetting(_userModel, index);
      } else if (data == 'failed' || data == 'eligibilityCheck') {
        setState(() {
          loadings[index] = false;
          currentStage = index + 1;
        });
      } else if (data == "refresh") {
        Account? user = await _userModel.refreshUserInfoWithNotLogin();
        if (user != null) {
          setState(() {
            isBusy = false;
            loadings[index] = false;
            needManualSettings[index] = false;
          });
        }
      } else if (data.toString().startsWith('needSteamLogin')) {
        if (countdownTimer != null) {
          countdownTimer?.cancel();
          countdownTimer = null;
        }
        setState(() {
          loadings[index] = false;
          currentStage = 0;
          isBusy = false;
          needManualSettings[index] = false;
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

        // _userModel.logout();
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
      } else {
        setState(() {
          isBusy = false;
          loadings[index] = false;
        });
      }
      _checkIfCompleted();
    });
  }

  List<Widget> getVisibilityComponents(UserModel userModel) {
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
    bool isPublic = steamInventoryVisibilityIsEffective();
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
            : Container(
                height: 50.h,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                    border:
                        Border.all(color: AppColors.primaryYellow, width: 1)),
                child: BtnCustomWidget(
                    padding:
                        const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
                    backgroundColor: Colors.transparent,
                    title: needManualSettings[1]
                        ? S.current.goToSet
                        : '    ' + S.current.obtain + '    ',
                    titleColor: AppColors.primaryYellow,
                    titleSize: fontSize,
                    onPressed: () async {
                      needManualSettings[1]
                          ? settingAndGet(userModel, 1)
                          : triggerGetSetting(userModel, 1);
                    }),
              ),
      );
    }

    return components;
  }

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context) {
    final user = context.read<UserModel>();
    final steamTradeUrl = getSteamTradeUrl(user);

    return Column(
      children: <Widget>[
        Container(
            margin: EdgeInsets.only(top: 20.h),
            child: Column(children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    alignment: Alignment.centerLeft,
                    height: 50.h,
                    child: Text(
                      S.current.tradeUrlSteam,
                      style: TextStyle(
                          color: AppColors.color333,
                          fontSize: duSetFontSize(24)),
                    ),
                  ),
                  TextButton(
                    style: ButtonStyle(
                        foregroundColor:
                            MaterialStateProperty.all(AppColors.primaryYellow)),
                    onPressed: () async {
                      triggerManualGetSetting(user, 0);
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
                      : steamTradeUrlIsEffective()
                          ? IconFont(IconNames.icon_complete,
                              color: AppColors.okGreenStr,
                              size: duSetFontSize(25))
                          : Container(
                              height: 50.h,
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(2)),
                                  border: Border.all(
                                      color: AppColors.primaryYellow,
                                      width: 1)),
                              child: BtnCustomWidget(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 3),
                                  backgroundColor: Colors.transparent,
                                  title: needManualSettings[0]
                                      ? S.current.goToSet
                                      : '    ' + S.current.obtain + '    ',
                                  titleColor: AppColors.primaryYellow,
                                  titleSize: fontSize,
                                  onPressed: () async {
                                    needManualSettings[0]
                                        ? settingAndGet(user, 0)
                                        : triggerGetSetting(user, 0);
                                  }),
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
                  controller: TextEditingController(text: steamTradeUrl),
                  decoration: greyInputDecoration),
            ])),
        // Container(
        //     margin: EdgeInsets.only(top: 50.h),
        //     child: Column(children: <Widget>[
        //       Row(
        //         children: <Widget>[
        //           Container(
        //               alignment: Alignment.centerLeft,
        //               height: 50.h,
        //               child: Text(
        //                 "Steam API KEY",
        //                 style: TextStyle(
        //                     color: AppColors.color333,
        //                     fontSize: duSetFontSize(24)),
        //               )),
        //           TextButton(
        //             style: ButtonStyle(
        //                 foregroundColor:
        //                     MaterialStateProperty.all(AppColors.primaryYellow)),
        //             onPressed: () async {
        //               triggerManualGetSetting(user, 1);
        //             },
        //             child: Text(
        //               '${S.current.goToGet}>>',
        //               style: const TextStyle(
        //                 fontSize: 12,
        //                 decoration: TextDecoration.underline,
        //               ),
        //             ),
        //           ),
        //           Expanded(child: Container()),
        //           loadings[1]
        //               ? Container(
        //                   width: 50.h,
        //                   height: 50.h,
        //                   margin: const EdgeInsets.only(right: 5),
        //                   constraints: BoxConstraints.expand(
        //                     width: 22.w,
        //                     height: 22.w,
        //                   ),
        //                   child: const CircularProgressIndicator(
        //                       strokeWidth: 2, color: AppColors.primaryYellow))
        //               : (user.user!.steamApiKey != null &&
        //                       user.user!.steamApiKey != "")
        //                   ? IconFont(IconNames.icon_complete,
        //                       color: AppColors.okGreenStr,
        //                       size: duSetFontSize(25))
        //                   : Container(
        //                       height: 50.h,
        //                       decoration: BoxDecoration(
        //                           borderRadius: const BorderRadius.all(
        //                               Radius.circular(2)),
        //                           border: Border.all(
        //                               color: AppColors.primaryYellow,
        //                               width: 1)),
        //                       child: BtnCustomWidget(
        //                           padding: const EdgeInsets.symmetric(
        //                               vertical: 2, horizontal: 3),
        //                           backgroundColor: Colors.transparent,
        //                           title: needManualSettings[1]
        //                               ? S.current.goToSet
        //                               : '    ' + S.current.obtain + '    ',
        //                           titleColor: AppColors.primaryYellow,
        //                           titleSize: fontSize,
        //                           onPressed: () async {
        //                             needManualSettings[1]
        //                                 ? settingAndGet(user, 1)
        //                                 : triggerGetSetting(user, 1);
        //                           }),
        //                     ),
        //         ],
        //       ),
        //       const SizedBox(
        //         height: 13,
        //       ),
        //       TextField(
        //           obscureText: true,
        //           readOnly: true,
        //           style: TextStyle(
        //               color: AppColors.darkerText, fontSize: duSetFontSize(24)),
        //           controller:
        //               TextEditingController(text: user.user!.steamApiKey),
        //           decoration: greyInputDecoration),
        //     ])),
        // Container(
        //     margin: EdgeInsets.only(top: 20.h),
        //     child: Text(
        //       S.current.getApiKeyReasonTips,
        //       style: TextStyle(
        //           color: AppColors.color999, fontSize: duSetFontSize(22)),
        //     )),
        Container(
            margin: EdgeInsets.only(top: 30.h),
            child: Column(children: <Widget>[
              Row(children: getVisibilityComponents(user)),
            ])),
        // Container(
        //     margin: EdgeInsets.only(top: 30.h),
        //     child: Text(
        //         "${S.current.getSteamInfoRemindFirst}\n${S.current.getSteamInfoRemindSecond}",
        //         style: TextStyle(
        //             color: AppColors.color999, fontSize: duSetFontSize(22)))),
        // Container(
        //     padding: const EdgeInsets.only(top: 12),
        //     alignment: Alignment.centerLeft,
        //     child: Text(S.current.getSteamInfoRemindHighlight,
        //         style: TextStyle(
        //             color: AppColors.alarmRed, fontSize: duSetFontSize(22)))),
      ],
    );
  }

  void doCheck(UserModel _userModel) {
    if ((currentStage < 0 || currentStage > 1) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        isBusy = false;
        currentStage = 0;
      });
    } else {
      var settingStatusReady = [
        steamTradeUrlIsEffective(),
        // steamApiKeyIsEffective(),
        steamInventoryVisibilityIsEffective()
      ];
      if (settingStatusReady[currentStage]) {
        setState(() {
          currentStage++;
        });
      } else if (currentStage >= 0 && !loadings[0] && !loadings[1]) {
        triggerGetSetting(_userModel, currentStage);
      }
    }
  }

  /// 完成设置方法
  void finishConfigMethod() {
    EventTrackerRegister.registerClickFinishSetBtn();
    context.router.popUntilRoot();
    context.router.push(GuideOnePageRoute()).then(
          (value) => eventBusUtil.emit(TradeFlowStudyEndEvent()),
        );
  }

  /// 一键设置方法
  void oneKeySetMethod(UserModel _userModel) {
    if (!isBusy) {
      EventTrackerRegister.registerClickOneKeySet();
      // 循环检测当前环节，直到环节结束
      doCheck(_userModel);
      isBusy = true;
      countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        doCheck(_userModel);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserModel>();
    // 自动触发一次一键设置
    if (!initialed) {
      setState(() {
        initialed = true;
      });
      // oneKeySetMethod(user);
      doCheck(user);
    }
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 100.h,
              ),
              Text(S.current.pleaseFinishSetBeforeTransaction,
                  style: TextStyle(
                      fontSize: duSetFontSize(46),
                      fontWeight: FontWeight.bold)),
              const SizedBox(
                height: 16,
              ),
              Expanded(
                  child: ListView(
                children: [
                  const SizedBox(
                    height: 16,
                  ),
                  // 用户基础信息
                  _buildUserBaseMsg(context, user),
                  const SizedBox(
                    height: 16,
                  ),
                  // 交易链接、API KEY等表单信息
                  buildFormWidget(context),
                ],
              )),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 20),
                child: Column(
                  children: <Widget>[
                    // 一键设置按钮
                    BtnCustomWidget(
                        title: completed
                            ? S.current.completeSetup
                            : S.current.oneKeySet,
                        titleColor: AppColors.colorFFF,
                        // 背景
                        titleSize: duSetFontSize(28),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        radius: 6,
                        titleFontWeight: fontWeightMedium,
                        onPressed: isBusy
                            ? null
                            : () async {
                                // getSteamSummary();
                                (completed && !isBusy)
                                    ? finishConfigMethod()
                                    : oneKeySetMethod(user);
                              }),
                    completed
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 32),
                          )
                        :
                        // 跳过按钮
                        BtnCustomWidget(
                            backgroundColor: Colors.transparent,
                            title: S.current.skip,
                            titleColor: AppColors.fromHex('#828292'),
                            titleSize: duSetFontSize(28),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            radius: 6,
                            titleFontWeight: fontWeightMedium,
                            onPressed: () async {
                              if (!isBusy) {
                                // 打点：点击跳过按钮
                                EventTrackerRegister.registerClickSkipBtn();
                                final result =
                                    await presentSkipSteamSettingDialog(
                                        context);
                                if (result == true) {
                                  // 打点：点击确认跳过
                                  var setResult = 0;
                                  if (steamTradeUrlIsEffective()) {
                                    setResult++;
                                  }
                                  // if (steamApiKeyIsEffective()) {
                                  //   setResult++;
                                  // }
                                  if (steamInventoryVisibilityIsEffective()) {
                                    setResult++;
                                  }

                                  EventTrackerRegister
                                      .registerClickPopupSkipBtn(setResult);
                                  NavigatorUtils.popRootAndPush(
                                      context, const GuideOnePageRoute());
                                }
                              }
                            },
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*
  创建用户基础信息视图
   */
  Widget _buildUserBaseMsg(BuildContext context, UserModel userModel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// 头像
        SizedBox(
          width: 100.w,
          height: 100.w,
          child: ClipOval(
            child: NetImage(
              fit: BoxFit.cover,
              placeholder: Assets.images.my.defaultAvatar.toImageProvider,
              url: userModel.avatar,
            ),
          ),
        ),

        const SizedBox(
          width: Dimens.gap12,
        ),

        /// 详细信息
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                userModel.showName,
                style:
                    TextStyle(color: Colors.black, fontSize: duSetFontSize(32)),
              ),
              Container(
                  margin: EdgeInsets.only(top: 10.h),
                  child: Text(
                    "Steam Id: " + userModel.user!.steamId,
                    style: TextStyle(
                        color: Colors.black, fontSize: duSetFontSize(24)),
                  ))
            ],
          ),
        ),
      ],
    );
  }
}
