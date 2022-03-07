import 'dart:async';
import 'dart:io';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/settings/widgets/steam_trade_state.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/invisible_webview_page.dart';
import 'package:cs2go_app/widgets/loadingButton.dart';
import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

class SteamSettingPage extends StatefulWidget {
  SteamSettingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SteamSettingPageState createState() => _SteamSettingPageState();
}


//边框样式
OutlineInputBorder _outlineInputBorder = OutlineInputBorder(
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
  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
  //内容内边距，影响高度
  border: _outlineInputBorder,
  //边框，一般下面的几个边框一起设置
  //keyboardType: TextInputType.number, //键盘类型

);

Future<SteamSummary?> getSteamSummary() async {
  final api = getOpenapi().getSteamInventoryApi();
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
  bool tradeUrlLoading = false;
  bool steamApiKeyLoading = false;
  bool inventoryVisibleLoading = false;
  bool isBusy = false;
  int currentStage = 0;
  late Timer countdownTimer;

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
      print(e);
    }
    return false;
  }

  Future<void> triggerGetSetting(UserModel _userModel,int index) async {
    String title = Uri.encodeComponent("STEAM");

    switch(index){
      case 0:
        setState((){
          tradeUrlLoading = true;
        });
        String url =
            'https://steamcommunity.com/profiles/' +
                _userModel.user!.steamId +
                '/tradeoffers/privacy';
        String url2 = Uri.encodeComponent(url);
        String? token = await _userModel.getToken();
        Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false, // set to false
              pageBuilder: (_, __, ___) => InvisibleWebViewPage(
                  token,
                  title,
                  url2),
            )).then((data) async {
          if (data == 'refresh')
          {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if(user!=null){
              setState((){
                tradeUrlLoading = false;
                currentStage = index+1;
              });
            }

          }
        });
        break;
      case 1:
        setState((){
          steamApiKeyLoading = true;
        });
        String url = Uri.encodeComponent(
            'https://steamcommunity.com/dev/apikey');
        String? token = await _userModel.getToken();

        Navigator.push(
            context,
            PageRouteBuilder(
              opaque: false, // set to false
              pageBuilder: (_, __, ___) => InvisibleWebViewPage(
                  token,
                  title,
                  url),
            )).then((data) async {
          if (data == 'refresh')
          {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if(user!=null){
              setState((){
                steamApiKeyLoading = false;
                currentStage = index+1;
              });
            }
          }
        });
        break;
      case 2:
        setState((){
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
              pageBuilder: (_, __, ___) => InvisibleWebViewPage(
                  token,
                  title,
                  url),
            )).then((data) async {


          if (data == 'refresh')
          {
            Account? user = await _userModel.refreshUserInfoWithNotLogin();
            if(user!=null){
              setState((){
                inventoryVisibleLoading = false;
                currentStage = index+1;
              });
            }
          }
        });
        ;
        break;
      default:
        break;
    };

  }

  List<Widget> getVisibilityComponents(
      UserModel userModel) {
    final fontSize = duSetFontSize(24);
    List<Widget> components = [];
    components.add(Text(
      "Steam 库存公开：",
      style: TextStyle(color: Colours.ADColor('#585865'), fontSize: fontSize),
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
        inventoryVisibleLoading?
        SizedBox(
            width:22.w,
            height:22.w,
            //默认 指示器
            child: CircularProgressIndicator(strokeWidth: 2,color:AppColors.primaryBtn))
            :Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(2)),
              border: Border.all(color: AppColors.primaryYellow, width: 1)),
          child: BtnCustomWidget(
              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
              backgroundColor: Colors.transparent,
              title: '设置公开',
              titleColor: AppColors.primaryYellow,
              titleSize: fontSize,
              onPressed: () async {
                triggerGetSetting(userModel,2);
              }),
        ),
      );
    }

    return components;
  }

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);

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
                            color: Colours.ADColor('#585865'),
                            fontSize: duSetFontSize(24)),
                      ),
                      Expanded(child: Container()),
                      tradeUrlLoading?
                      SizedBox(
                          width:22.w,
                          height:22.w,
                          //默认 指示器
                          child: CircularProgressIndicator(strokeWidth: 2,color:AppColors.primaryBtn))
                          :(_userModel.user!.steamTradeUrl != null &&
                          _userModel.user!.steamTradeUrl != "")
                          ? IconFont(IconNames.icon_select,
                          color: "#50CAA4", size: duSetFontSize(25))
                          : TextButton(
                        style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                )),
                            side: MaterialStateProperty.all(BorderSide(
                              color: AppColors.primaryBtn,
                            )),
                            foregroundColor: MaterialStateProperty.all(
                                AppColors.primaryBtn)),
                        onPressed: () async {
                          triggerGetSetting(_userModel,0);
                        },
                        child: Text('获取'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 13,
                  ),
                  TextField(
                      readOnly: true,
                      style: TextStyle(
                          color: Colours.app_main, fontSize: duSetFontSize(24)),
                      controller: TextEditingController(
                          text: _userModel.user!.steamTradeUrl),
                      decoration: greyInputDecoration
                  ),
                ])),
            Container(
                margin: EdgeInsets.only(top: 50.h),
                child: Column(children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        "Steam API KEY",
                        style: TextStyle(
                            color: Colours.ADColor('#585865'),
                            fontSize: duSetFontSize(24)),
                      ),
                      Expanded(child: Container()),
                      steamApiKeyLoading?
                      SizedBox(
                          width:22.w,
                          height:22.w,
                          //默认 指示器
                          child: CircularProgressIndicator(strokeWidth: 2,color:AppColors.primaryBtn))
                          :(_userModel.user!.steamApiKey != null &&
                          _userModel.user!.steamApiKey != "")
                          ? IconFont(IconNames.icon_select,
                          color: "#50CAA4", size: duSetFontSize(25))
                          : TextButton(
                        style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                )),
                            side: MaterialStateProperty.all(BorderSide(
                              color: AppColors.primaryBtn,
                            )),
                            foregroundColor: MaterialStateProperty.all(
                                AppColors.primaryBtn)),
                        onPressed: () async {
                          triggerGetSetting(_userModel,1);

                        },
                        child: Text('获取'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 13,
                  ),
                  TextField(
                      obscureText:true,
                      readOnly: true,
                      style: TextStyle(
                          color: Colours.darker_text, fontSize: duSetFontSize(24)),
                      controller:
                      TextEditingController(text: _userModel.user!.steamApiKey),
                      decoration: greyInputDecoration),
                ])),
            Container(
                margin: EdgeInsets.only(top: 20.h),
                child: Text(
                  "需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。",
                  style: TextStyle(
                      color: Colours.ADColor('#8F8F8F'),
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
                        color: Colours.ADColor('#8F8F8F'),
                        fontSize: duSetFontSize(22)))),
            Container(
                padding: EdgeInsets.only(top: 12),
                alignment: Alignment.centerLeft,
                child: Text("也请您注意请勿乱点击外展链接，防止API KEY被劫持",
                    style: TextStyle(
                        color: Colours.ADColor('#F43040'),
                        fontSize: duSetFontSize(22)))),
          ],
        ));
  }


  void doCheck(UserModel _userModel){
    var settingStatusReady  = [
      (_userModel.user!.steamTradeUrl != null &&
          _userModel.user!.steamTradeUrl != ""),
      (_userModel.user!.steamApiKey != null &&
          _userModel.user!.steamApiKey != ""),
      (_userModel.user!.steamInventoryVisibility != null &&
          _userModel.user!.steamInventoryVisibility == 3)
    ];
    if(!settingStatusReady[currentStage]){
      triggerGetSetting(_userModel,currentStage);
    }else{
      setState(() {
        currentStage++;
      });
    }
    if(currentStage>2){
      countdownTimer.cancel();
      countdownTimer;
      setState(() {
        currentStage = -1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("Steam设置"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: buildBody(context, model)
      // FutureBuilder(
      //   future: getSteamSummary(),
      //   builder: (BuildContext context, AsyncSnapshot<SteamSummary?> snapshot) {
      //     return buildBody(context, snapshot.data, model);
      //   },
      // ),
    );
  }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }


  Widget buildBody(
      BuildContext context, UserModel user) {
    return SafeArea(
      child: Column(
        children: [
          /// 提示信息
          Container(
            alignment: Alignment.center,
            color: Colors.black,
            height: 30,
            child: Text(
              "绑定Steam遇到问题？请前往“帮助中心”“问题反馈”进行反馈",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          /// 基本信息
          Container(
            color: AppColors.settingCardBackground,
            height: 90,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Dimens.gap_dp15,
                vertical: Dimens.gap_dp10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  /// 头像
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0x7FFFFFFF), width: 3),
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                    ),
                    child: new ClipRRect(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: avatar_url(user.avatar),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: Dimens.gap_dp8,
                  ),

                  /// 详细信息
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Container(
                              child: Text(
                                user.showName,
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ),
                            Container(
                              child: Text(
                                "(steam注册时间：" +
                                    (user.user?.steamCreateTime != null
                                        ?
                                        user.user!.steamCreateTime!
                                            .toLocal()
                                            .formattedByYYYYMMDD
                                        : '---') +
                                    ")",
                                style:
                                    TextStyle(color: Colors.white, fontSize: 9),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                                child: Text(
                              "steam id：" + (user.user?.steamId ?? '--'),
                              style:
                                  TextStyle(color: Colors.white, fontSize: 9),
                            ))
                          ],
                        ),
                        Row(
                          children: [
                            user.user?.steamInventoryVisibility==3 && user.user?.steamApiKey!=null && user.user?.steamTradeUrl !=null?
                            SteamTradeState(type: SteamTradeStateType.normal):
                            SteamTradeState(type: SteamTradeStateType.error),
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
            padding:EdgeInsets.symmetric(horizontal: 30.w, vertical: 20),
            child:buildFormWidget(context),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 30),
            child: Column(
              children: <Widget>[
                BtnCustomWidget(
                    title: '一键设置',
                    titleSize: duSetFontSize(28),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    radius: 6,
                    titleFontWeight: fontWeightMedium,
                    onPressed: () async {
                      // 对三个设置按顺序轮流判断进行抓取
                      isBusy = tradeUrlLoading || steamApiKeyLoading || inventoryVisibleLoading;
                      if(!isBusy){
                        // 循环检测当前环节，直到环节结束
                        doCheck(user);
                        countdownTimer =
                        new Timer.periodic(new Duration(seconds: 3), (timer) {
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

  Widget _buildStateWidget(String text) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: Colours.ADColor('#F2F4F4'),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colours.ADColor('#181723'),
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
