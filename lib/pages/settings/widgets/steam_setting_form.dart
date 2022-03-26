import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/webview_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class SteamSettingForm extends StatefulWidget {
  const SteamSettingForm({Key? key}) : super(key: key);

  @override
  _SteamSettingFormState createState() => _SteamSettingFormState();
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

class _SteamSettingFormState extends State<SteamSettingForm> {
  List<bool> loadings = [false, false, false];
  bool isBusy = false;
  int currentStage = 0;
  Timer? countdownTimer;
  bool initialed = false;
  bool completed = false;
  List<bool> needManualSettings = [false, false, false];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    if (countdownTimer != null) {
      countdownTimer?.cancel();
    }
    super.dispose();
  }

  Future<void> triggerGetSetting(UserModel _userModel, int index) async {
    String title = Uri.encodeComponent("STEAM");
    setState(() {
      loadings[index] = true;
      isBusy = true;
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
    if ((currentStage < 0 || currentStage > 2) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        currentStage = -1;
      });
    }
    Navigator.push(
        context,
        PageRouteBuilder(
          opaque: false, // set to false
          pageBuilder: (_, __, ___) => InvisibleWebViewPage(
              token, title, url2, SteamUtils.getSteamCookies()),
        )).then((data) async {
      if (data == 'refresh') {
        Account? user = await _userModel.refreshUserInfoWithNotLogin();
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
          });
        }
      } else if (data == 'failed') {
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
          currentStage = -1;
          isBusy = false;
          needManualSettings[index] = false;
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
        NavigatorUtils.push(
          context,
          WebViewPageRoute(
              title: title,
              url: SteamLink.steamWebLogin,
              token: null,
              initialCookies: SteamUtils.getSteamCookies()),
        );
      }
    });
  }

  Future<void> settingAndGet(UserModel _userModel, int index) async {
    String? token = await _userModel.getToken();
    String title = Uri.encodeComponent("STEAM");
    String url2 = "";

    switch (index) {
      case 1:
        url2 = Uri.encodeComponent('https://steamcommunity.com/dev/apikey');
        break;
      case 2:
        setState(() {
          loadings[index] = true;
          isBusy = true;
        });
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
          pageBuilder: (_, __, ___) =>
              WebViewPage(token, title, url2, SteamUtils.getSteamCookies()),
        )).then((data) async {
      // 返回时再次尝试获取
      if (data == "retry") {
        triggerGetSetting(_userModel, index);
      } else if (data == "refresh") {
        Account? user = await _userModel.refreshUserInfoWithNotLogin();
        if (user != null) {
          setState(() {
            isBusy = false;
          });
          setState(() {
            loadings[index] = false;
            needManualSettings[index] = false;
          });
        }
      }
      setState(() {
        isBusy = false;
        loadings[index] = false;
      });
    });
  }

  List<Widget> getVisibilityComponents(UserModel userModel) {
    final fontSize = duSetFontSize(24);
    List<Widget> components = [];
    components.add(Text(
      "Steam 库存公开：",
      style: TextStyle(color: AppColors.fromHex('#585865'), fontSize: fontSize),
    ));
    bool isPublic = (userModel.user!.steamInventoryVisibility != null &&
        userModel.user!.steamInventoryVisibility == 3);
    if (isPublic) {
      components.add(Text("已公开",
          style: TextStyle(color: AppColors.okGreen, fontSize: fontSize)));
      components.add(Expanded(child: Container()));
      components.add(IconFont(IconNames.icon_complete,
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
                    strokeWidth: 2, color: AppColors.primaryYellow))
            : Container(
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                    border:
                        Border.all(color: AppColors.primaryYellow, width: 1)),
                child: BtnCustomWidget(
                    padding:
                        const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
                    backgroundColor: Colors.transparent,
                    title: needManualSettings[2] ? '前往设置' : '    获取    ',
                    titleColor: AppColors.primaryYellow,
                    titleSize: fontSize,
                    onPressed: () async {
                      needManualSettings[2]
                          ? settingAndGet(userModel, 2)
                          : triggerGetSetting(userModel, 2);
                    }),
              ),
      );
    }

    return components;
  }

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);

    if (_userModel.user!.steamTradeUrl != null &&
        _userModel.user!.steamTradeUrl != "" &&
        _userModel.user!.steamApiKey != null &&
        _userModel.user!.steamApiKey != "" &&
        _userModel.user!.steamInventoryVisibility != null &&
        _userModel.user!.steamInventoryVisibility == 3) {
      setState(() {
        completed = true;
      });
    }

    return Column(
      children: <Widget>[
        Container(
            margin: EdgeInsets.only(top: 20.h),
            child: Column(children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    "Steam 交易链接",
                    style: TextStyle(
                        color: AppColors.fromHex('#585865'),
                        fontSize: duSetFontSize(24)),
                  ),
                  Expanded(child: Container()),
                  loadings[0]
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          //默认 指示器
                          child: const CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primaryYellow))
                      : (_userModel.user!.steamTradeUrl != null &&
                              _userModel.user!.steamTradeUrl != "")
                          ? IconFont(IconNames.icon_complete,
                              color: "#50CAA4", size: duSetFontSize(25))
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
                  Expanded(child: Container()),
                  loadings[1]
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          //默认 指示器
                          child: const CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.primaryYellow))
                      : (_userModel.user!.steamApiKey != null &&
                              _userModel.user!.steamApiKey != "")
                          ? IconFont(IconNames.icon_complete,
                              color: "#50CAA4", size: duSetFontSize(25))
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
                                needManualSettings[1]
                                    ? settingAndGet(_userModel, 1)
                                    : triggerGetSetting(_userModel, 1);
                              },
                              child: needManualSettings[1]
                                  ? const Text('前往设置')
                                  : const Text('获取'),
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
    if ((currentStage < 0 || currentStage > 2) && countdownTimer != null) {
      countdownTimer?.cancel();
      countdownTimer = null;
      setState(() {
        isBusy = false;
        currentStage = -1;
      });
    } else {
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWidget(context);
  }
}
