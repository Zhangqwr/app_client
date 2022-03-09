import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class SteamInfoPage extends StatefulWidget {
  const SteamInfoPage(@QueryParam("accountInfo") this.accountInfo,
      {Key? key, this.params})
      : super(key: key);
  final params;
  final Account? accountInfo;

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
  final double _slaSize = duSetFontSize(26); // 协议文字大小

  bool tradeUrlLoading = false;
  bool steamApiKeyLoading = false;
  bool inventoryVisibleLoading = false;
  bool isBusy = false;
  int currentStage = 0;
  late Timer countdownTimer;
  static Logger logger = Logger();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    countdownTimer.cancel();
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

  Future<void> triggerGetSetting(UserModel _userModel, int index) async {
    String title = Uri.encodeComponent("STEAM");

    switch (index) {
      case 0:
        setState(() {
          tradeUrlLoading = true;
        });
        String url = 'https://steamcommunity.com/profiles/' +
            _userModel.user!.steamId +
            '/tradeoffers/privacy';
        String url2 = Uri.encodeComponent(url);
        String? token = await _userModel.getToken();
        Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false, // set to false
              pageBuilder: (_, __, ___) =>
                  InvisibleWebViewPage(token, title, url2,SteamUtils.getSteamCookies()),
            )).then((data) async {
          if (data == 'refresh') {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if (user != null) {
              setState(() {
                tradeUrlLoading = false;
                currentStage = index + 1;
              });
            }
          }else if(data == 'failed'){
            setState(() {
              inventoryVisibleLoading = false;
              currentStage = index + 1;
            });
          }
          if (currentStage > 2) {
            countdownTimer.cancel();
            countdownTimer;
            setState(() {
              currentStage = -1;
            });
          }
        });
        break;
      case 1:
        setState(() {
          steamApiKeyLoading = true;
        });
        String url = Uri.encodeComponent(SteamLink.apikey);
        String? token = await _userModel.getToken();

        Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false, // set to false
              pageBuilder: (_, __, ___) =>
                  InvisibleWebViewPage(token, title, url,SteamUtils.getSteamCookies()),
            )).then((data) async {
          if (data == 'refresh') {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if (user != null) {
              setState(() {
                steamApiKeyLoading = false;
                currentStage = index + 1;
              });
            }
          }else if(data == 'failed'){
            setState(() {
              inventoryVisibleLoading = false;
              currentStage = index + 1;
            });
          }
          if (currentStage > 2) {
            countdownTimer.cancel();
            countdownTimer;
            setState(() {
              currentStage = -1;
            });
          }
        });
        break;
      case 2:
        setState(() {
          inventoryVisibleLoading = true;
        });
        String title = Uri.encodeComponent("STEAM");
        String url = Uri.encodeComponent(
            'https://steamcommunity.com/profiles/' +
                _userModel.user!.steamId +
                '/edit/settings');
        String? token = await _userModel.getToken();

        Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false, // set to false
              pageBuilder: (_, __, ___) =>
                  InvisibleWebViewPage(token, title, url,SteamUtils.getSteamCookies()),
            )).then((data) async {
          if (data == 'refresh') {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if (user != null) {
              setState(() {
                inventoryVisibleLoading = false;
                currentStage = index + 1;
              });
            }
          }else if(data == 'failed'){
            setState(() {
              inventoryVisibleLoading = false;
              currentStage = index + 1;
            });
          }else if(data == 'reload'){
            Navigator.push(
                context,
                PageRouteBuilder(
                  opaque: false, // set to false
                  pageBuilder: (_, __, ___) =>
                      InvisibleWebViewPage(token, title, url,SteamUtils.getSteamCookies()),
                )).then((data) async {
              if (data == 'refresh') {
                Account? user = await _userModel.refreshUserInfoWithNotLogin();
                if (user != null) {
                  setState(() {
                    inventoryVisibleLoading = false;
                    currentStage = index + 1;
                  });
                }
              }else if(data == 'failed'){
                setState(() {
                  inventoryVisibleLoading = false;
                  currentStage = index + 1;
                });
              }
              if (currentStage > 2) {
                countdownTimer.cancel();
                countdownTimer;
                setState(() {
                  currentStage = -1;
                });
              }
            });
          }
          if (currentStage > 2) {
            countdownTimer.cancel();
            countdownTimer;
            setState(() {
              currentStage = -1;
            });
          }
        });

        break;
      default:
        break;
    }

  }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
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
        inventoryVisibleLoading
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

    if (_userModel.user!.steamTradeUrl != null &&
        _userModel.user!.steamTradeUrl != "" &&
        _userModel.user!.steamApiKey != null &&
        _userModel.user!.steamApiKey != "" &&
        _userModel.user!.steamInventoryVisibility != null &&
        _userModel.user!.steamInventoryVisibility == 3) {
      NavigatorUtils.replaceRoute(context, GuideOnePageRoute());
    }
    return Container(
        child: Column(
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
                  tradeUrlLoading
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
                  Expanded(child: Container()),
                  steamApiKeyLoading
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
    ));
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
    if (!settingStatusReady[currentStage]) {
      triggerGetSetting(_userModel, currentStage);
    } else {
      setState(() {
        currentStage++;
      });
    }
    if (currentStage > 2) {
      countdownTimer.cancel();
      countdownTimer;
      setState(() {
        currentStage = -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    // 请求库存公开状态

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
              Text("请在交易前完成以下设置",
                  style: TextStyle(
                      fontSize: duSetFontSize(40),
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
                  _buildUserBaseMsg(context, _userModel),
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
                    BtnCustomWidget(
                        title: '一键设置',
                        titleSize: duSetFontSize(28),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        radius: 6,
                        titleFontWeight: fontWeightMedium,
                        onPressed: () async {
                          // 对三个设置按顺序轮流判断进行抓取
                          isBusy = tradeUrlLoading ||
                              steamApiKeyLoading ||
                              inventoryVisibleLoading;
                          if (!isBusy) {
                            // 循环检测当前环节，直到环节结束
                            doCheck(_userModel);
                            countdownTimer =
                                Timer.periodic(Duration(seconds: 3), (timer) {
                              doCheck(_userModel);
                            });
                          }
                        }),
                    BtnCustomWidget(
                        backgroundColor: Colors.transparent,
                        title: '跳过',
                        titleColor: AppColors.fromHex('#828292'),
                        titleSize: duSetFontSize(28),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        radius: 6,
                        titleFontWeight: fontWeightMedium,
                        onPressed: () {
                          context.router.popUntilRoot();
                        }),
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
              placeholder: Assets.images.my.defaultAvatar,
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
              Container(
                child: Text(
                  userModel.showName,
                  style: TextStyle(
                      color: Colors.black, fontSize: duSetFontSize(32)),
                ),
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

  /*
  创建底部组件
   */
  Widget _buildAgreementWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 100.w),
      child: SizedBox(
        width: double.infinity,
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: '跳过',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.router.popUntilRoot();
              },
            style: TextStyle(
              color: AppColors.darkerText,
              fontSize: baseTextSize,
            ),
          ),
        ),
      ),
    );
  }
}
