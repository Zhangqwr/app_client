import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/tmp_login_widget.dart';
import 'package:cs2go_app/pages/webView/index.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

import '../../widgets/yellowButton.dart';
import 'components/BasicBtn/BasicBtn.dart';
import 'components/CustomCheckbox/CustomCheckbox.dart';
import 'components/CustomInput/CustomInput.dart';
import 'package:cs2go_app/utils/screen.dart';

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
OutlineInputBorder _outlineInputBorder = OutlineInputBorder(
  gapPadding: 0,
  borderSide: BorderSide(
    color: AppColors.greyBlock,
  ),
);

var greyInputDecoration = InputDecoration(
  fillColor: AppColors.greyBlock,//背景颜色，必须结合filled: true,才有效
  filled: true,//重点，必须设置为true，fillColor才有效
  isCollapsed: true,//重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),//内容内边距，影响高度
  border: _outlineInputBorder,//边框，一般下面的几个边框一起设置
  //keyboardType: TextInputType.number, //键盘类型
  //obscureText: true,//密码模式
  focusedBorder: _outlineInputBorder,
  enabledBorder: _outlineInputBorder,
  disabledBorder: _outlineInputBorder,
  focusedErrorBorder: _outlineInputBorder,
  errorBorder: _outlineInputBorder,
);

class _SteamInfoPageState extends State<SteamInfoPage> {
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 26.sp; // 协议文字大小

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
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
      print(e);
    }
    return false;
  }


  // Future<bool> getInventoryVisibility() async {
  //   String title = Uri.encodeComponent("STEAM");
  //   String url = 'https://steamcommunity.com/profiles/' +
  //       user.user!.steamId +
  //       '/edit/settings';
  //   String url2 = Uri.encodeComponent(url);
  //   NavigatorUtils.push(
  //       context, WebViewPageRoute(title: title, url: url2)).then((data) => {
  //     refreshVisibility(data.toString())
  //   });
  // }

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  List<Widget> getVisibilityComponents(UserModel userModel, Future<String?> token){
    List<Widget> components = [];
    components.add(Text("Steam 库存公开："));
    bool isPublic = (userModel.user!.steamInventoryVisibility != null &&
        userModel.user!.steamInventoryVisibility == 3);
    if(isPublic){
      components.add(Text("已公开",style:TextStyle(color:AppColors.okGreen)));
      components.add(Expanded(child:Container()));
      components.add(IconFont(IconNames.icon_select, color: "#50CAA4",size:25.sp));
    }else{
      components.add(
          Container(
            margin:EdgeInsets.only(right:15.w),
            child:Text("未公开",style:TextStyle(color:AppColors.alarmRed)))
          );
      components.add(TextButton(
        style: ButtonStyle(
            shape: MaterialStateProperty.all(RoundedRectangleBorder(
              borderRadius:BorderRadius.circular(5.w),
            )),
            side:MaterialStateProperty.all(BorderSide(
              color:AppColors.primaryBtn,
            )),
            foregroundColor:
            MaterialStateProperty.all(AppColors.primaryBtn)),
        onPressed: () async {
          String title = Uri.encodeComponent("STEAM");
          String url = Uri.encodeComponent(
              'https://steamcommunity.com/profiles/' +
                  userModel.user!.steamId +
                  '/edit/settings');

          NavigatorUtils.push(
              context, WebViewPageRoute(title: title, url: url,token:await token)).then((data) => {
            if (data == 'refresh')
              {userModel.refreshUserInfo()}
          });;
        },
        child: Text('设置公开'),
      ),);
    }


    return components;
  }


  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context, Future<String?> token) {
    var _userModel = Provider.of<UserModel>(context);
    if(_userModel.user!.steamTradeUrl != null &&
        _userModel.user!.steamTradeUrl != "" &&
        _userModel.user!.steamApiKey != null &&
        _userModel.user!.steamApiKey != "" &&
        _userModel.user!.steamInventoryVisibility != null &&
        _userModel.user!.steamInventoryVisibility == 3){
      NavigatorUtils.replaceRoute(context, GuideOnePageRoute());
    }
    return Expanded(
        child: Container(
          margin:EdgeInsets.only(left: 30.w,right: 30.w),
            child: Column(
      children: <Widget>[
        Container(
          margin:EdgeInsets.only(top:20.h),
            child: Column(children: <Widget>[
          Row(
            children: <Widget>[
              Text("Steam 交易链接"),
              Expanded(
                child: Container()),
              (_userModel.user!.steamTradeUrl != null &&
                      _userModel.user!.steamTradeUrl != "")
                  ? IconFont(IconNames.icon_select, color: "#50CAA4",size:25.sp)
                  : TextButton(
                style: ButtonStyle(
                    shape: MaterialStateProperty.all(RoundedRectangleBorder(
                      borderRadius:BorderRadius.circular(5.w),
                    )),
                    side:MaterialStateProperty.all(BorderSide(
                      color:AppColors.primaryBtn,
                    )),
                    foregroundColor:
                    MaterialStateProperty.all(AppColors.primaryBtn)),
                      onPressed: () async {
                        String title = Uri.encodeComponent("STEAM");
                        String url2 = 'https://steamcommunity.com/profiles/' +
                            _userModel.user!.steamId +
                            '/tradeoffers/privacy';
                        String url3 = Uri.encodeComponent(url2);
                        NavigatorUtils.push(context,
                                WebViewPageRoute(title: title, url: url3,token:await token))
                            .then((data) => {
                                  if (data == 'refresh')
                                    {_userModel.refreshUserInfo()}
                                });
                      },
                      child: Text('获取'),
                    ),
            ],
          ),
          TextField(
              readOnly:true,
              style:TextStyle(color:Colours.darker_text),
              controller:
                  TextEditingController(text: _userModel.user!.steamTradeUrl),
              decoration: greyInputDecoration
          ),
        ])),
        Container(
            margin:EdgeInsets.only(top:20.h),
            child: Column(children: <Widget>[
          Row(
            children: <Widget>[
              Text("Steam API KEY"),
              Expanded(
                  child: Container()),
              (_userModel.user!.steamApiKey != null &&
                      _userModel.user!.steamApiKey != "")
                  ? IconFont(IconNames.icon_select, color: "#50CAA4",size:25.sp)
                  : TextButton(
                      style: ButtonStyle(
                          shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius:BorderRadius.circular(5.w),
                          )),
                          side:MaterialStateProperty.all(BorderSide(
                            color:AppColors.primaryBtn,
                          )),
                          foregroundColor:
                              MaterialStateProperty.all(AppColors.primaryBtn)),
                      onPressed: () async {
                        String title = Uri.encodeComponent("STEAM");
                        String url = Uri.encodeComponent(
                            'https://steamcommunity.com/dev/apikey');
                        NavigatorUtils.push(context,
                                WebViewPageRoute(title: title, url: url,token:await token))
                            .then((data) => {
                                  if (data == 'refresh')
                                    {_userModel.refreshUserInfo()}
                                });
                      },
                      child: Text('获取'),
                    ),
            ],
          ),
          TextField(
              readOnly:true,
              style:TextStyle(color:Colours.darker_text),
              controller:
                  TextEditingController(text: _userModel.user!.steamApiKey),
              decoration: greyInputDecoration
              ),
        ])),
        Container(
          margin:EdgeInsets.only(top:20.h),
          child:Text("需要卖家公开库存并提供Steam API KEY 进行交易报价检测，API KEY可以查询和取消交易报价，但不能创建和接受报价。")
        ),
        Container(
            margin:EdgeInsets.only(top:30.h),
            child: Column(children: <Widget>[
          Row(
            children: getVisibilityComponents(_userModel,token)
          ),
        ])),
      Container(
          margin:EdgeInsets.only(top:30.h),
          child:Text("1.如果您未创建过 API KEY，点击获取前往设置（需开通Steam市场功能 充值5美元）",
              style:TextStyle(color:AppColors.textGrey))
      ),
      Container(
          alignment: Alignment.centerLeft,
          child:Text("2.steam账号需绑定令牌，并超过7天",style:TextStyle(color:AppColors.textGrey))
      ),
        Container(
            alignment: Alignment.centerLeft,
            child:Text("也请您注意请勿乱点击外展链接，防止API KEY被劫持",style:TextStyle(color:AppColors.alarmRed))
        ),

      ],
    )));
  }

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    // 请求库存公开状态

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        child: Stack(
          children: [
            // 底部背景
            Container(
              color: Colors.white,
            ),
            // 功能区
            SafeArea(
              child: Container(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    SizedBox(
                      height: 168.h,
                    ),
                    Container(
                        margin: EdgeInsets.only(left: 30.w, bottom: 10.h),
                        color: Colors.transparent,
                        height: navBarHeight(context),
                        child: Text("请在交易前完成以下设置",
                            style: TextStyle(
                                fontSize: 38.sp, fontWeight: FontWeight.bold))),

                    /// 基本信息
                    Container(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimens.gap_dp15,
                          vertical: Dimens.gap_dp10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            /// 头像
                            Container(
                              width: 100.w,
                              height: 100.w,
                              child: ClipOval(
                                child: NetImage(
                                  fit: BoxFit.cover,
                                  placeholder: Assets.images.my.defaultAvatar,
                                  url: _userModel.avatar,
                                ),
                              ),
                            ),

                            SizedBox(
                              width: Dimens.gap_dp12,
                            ),

                            /// 详细信息
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    child: Text(
                                      _userModel.showName,
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 32.sp),
                                    ),
                                  ),
                                  Container(
                                      margin: EdgeInsets.only(top: 10.h),
                                      child: Text(
                                        "Steam Id: " + _userModel.user!.steamId,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 24.sp),
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    buildFormWidget(context,_userModel.getToken()),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 70.w, vertical: 20),
                      child: BasicBtn(
                        title: '一键设置',
                        color: AppColors.primaryBtn,
                        onPressed: () {
                          toastInfo("暂无此功能");
                        },
                      ),
                    ),
                    _buildAgreementWidget(),
                    SizedBox(
                      height: 100.h,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  创建底部组件
   */
  Widget _buildAgreementWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 100.w),
      child: Container(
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
              color: Colours.darker_text,
              fontSize: baseTextSize,
            ),
          ),
        ),
      ),
    );
  }
}
