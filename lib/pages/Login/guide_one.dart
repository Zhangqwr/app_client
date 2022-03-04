import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

import 'components/BasicBtn/BasicBtn.dart';

class GuideOnePage extends StatefulWidget {
  const GuideOnePage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _GuideOnePageState createState() => _GuideOnePageState();
}

//边框样式
OutlineInputBorder _outlineInputBorder = const OutlineInputBorder(
  gapPadding: 0,
  borderSide: BorderSide(
    color: AppColors.greyBlock,
  ),
);

var greyInputDecoration = InputDecoration(
  fillColor: AppColors.greyBlock, //背景颜色，必须结合filled: true,才有效
  filled: true, //重点，必须设置为true，fillColor才有效
  isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
  contentPadding:
      const EdgeInsets.symmetric(horizontal: 8, vertical: 10), //内容内边距，影响高度
  border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
  //keyboardType: TextInputType.number, //键盘类型
  //obscureText: true,//密码模式
  focusedBorder: _outlineInputBorder,
  enabledBorder: _outlineInputBorder,
  disabledBorder: _outlineInputBorder,
  focusedErrorBorder: _outlineInputBorder,
  errorBorder: _outlineInputBorder,
);

class _GuideOnePageState extends State<GuideOnePage> {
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

  /// 创建表单相关视图
  Widget buildFormWidget(BuildContext context, Future<String?> token) {
    var _userModel = Provider.of<UserModel>(context);

    return Expanded(
        child: Container(
            margin: EdgeInsets.only(left: 30.w, right: 30.w),
            child: Column(
              children: <Widget>[
                Container(
                    margin: EdgeInsets.only(top: 20.h),
                    child: Column(children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text("Steam 交易链接"),
                          Expanded(child: Container()),
                          (_userModel.user!.steamTradeUrl != null &&
                                  _userModel.user!.steamTradeUrl != "")
                              ? IconFont(IconNames.icon_select,
                                  color: "#50CAA4", size: 25.sp)
                              : TextButton(
                                  style: ButtonStyle(
                                      shape: MaterialStateProperty.all(
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(5.w),
                                      )),
                                      side:
                                          MaterialStateProperty.all(BorderSide(
                                        color: AppColors.primaryBtn,
                                      )),
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              AppColors.primaryBtn)),
                                  onPressed: () async {
                                    String title = Uri.encodeComponent("STEAM");
                                    String url2 =
                                        'https://steamcommunity.com/profiles/' +
                                            _userModel.user!.steamId +
                                            '/tradeoffers/privacy';
                                    String url3 = Uri.encodeComponent(url2);
                                    NavigatorUtils.push(
                                            context,
                                            WebViewPageRoute(
                                                title: title,
                                                url: url3,
                                                token: await token))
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
                          readOnly: true,
                          style: TextStyle(color: Colours.darker_text),
                          controller: TextEditingController(
                              text: _userModel.user!.steamTradeUrl),
                          decoration: greyInputDecoration),
                    ])),
                Container(
                    margin: EdgeInsets.only(top: 20.h),
                    child: Column(children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text("Steam API KEY"),
                          Expanded(child: Container()),
                          (_userModel.user!.steamApiKey != null &&
                                  _userModel.user!.steamApiKey != "")
                              ? IconFont(IconNames.icon_select,
                                  color: "#50CAA4", size: 25.sp)
                              : TextButton(
                                  style: ButtonStyle(
                                      shape: MaterialStateProperty.all(
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(5.w),
                                      )),
                                      side:
                                          MaterialStateProperty.all(BorderSide(
                                        color: AppColors.primaryBtn,
                                      )),
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              AppColors.primaryBtn)),
                                  onPressed: () async {
                                    String title = Uri.encodeComponent("STEAM");
                                    String url = Uri.encodeComponent(
                                        'https://steamcommunity.com/dev/apikey');
                                    NavigatorUtils.push(
                                            context,
                                            WebViewPageRoute(
                                                title: title,
                                                url: url,
                                                token: await token))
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
                          readOnly: true,
                          style: TextStyle(color: Colours.darker_text),
                          controller: TextEditingController(
                              text: _userModel.user!.steamApiKey),
                          decoration: greyInputDecoration),
                    ])),
                Container(
                    margin: EdgeInsets.only(top: 20.h),
                    child: Column(children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text("Steam 库存公开："),
                          (_userModel.user!.steamInventoryVisibility != null &&
                                  _userModel.user!.steamInventoryVisibility ==
                                      3)
                              ? Text("已公开")
                              : TextButton(
                                  style: ButtonStyle(
                                      textStyle:
                                          MaterialStateProperty.all(TextStyle(
                                        decoration: TextDecoration.underline,
                                      )),
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                              Colors.black)),
                                  onPressed: () async {
                                    String title = Uri.encodeComponent("STEAM");
                                    String url = Uri.encodeComponent(
                                        'https://steamcommunity.com/profiles/' +
                                            _userModel.user!.steamId +
                                            '/edit/settings');

                                    NavigatorUtils.push(
                                        context,
                                        WebViewPageRoute(
                                            title: title,
                                            url: url,
                                            token: await token));
                                  },
                                  child: Text('设置公开'),
                                ),
                        ],
                      ),
                    ]))
              ],
            )));
  }

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    // 请求库存公开状态

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("CS2GO交易流程"),
        elevation: 0.0,
        centerTitle: true,
        actions: [],
      ),
      body: Container(
        child: Stack(
          children: [
            // 底部背景
            Container(
              color: Colors.white,
            ),
            // 功能区
            SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      height: 50.h,
                    ),
                    Container(
                        margin: EdgeInsets.only(left: 0.w, bottom: 2.h),
                        color: Colors.transparent,
                        height: navBarHeight(context),
                        child: Text("交易基本流程",
                            style: TextStyle(
                                fontSize: 38.sp, fontWeight: FontWeight.bold))),

                    /// 分割线
                    Divider(
                      thickness: 4,
                      height: 1,
                      color: AppColors.primaryYellow,
                      indent: MediaQuery.of(context).size.width / 2 - 15,
                      endIndent: MediaQuery.of(context).size.width / 2 - 15,
                    ),

                    /// 流程图
                    Container(
                      height: MediaQuery.of(context).size.height * 0.4,
                      margin:
                          EdgeInsets.only(right: 10.w, top: 15.h, bottom: 10.h),
                      width: double.infinity,
                      decoration: new BoxDecoration(
                        image: new DecorationImage(
                          image: Assets.images.guideOne,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    Container(
                        margin:
                            EdgeInsets.only(left: 30.w, right: 30.w, top: 30.h),
                        width: double.infinity,
                        alignment: Alignment.centerLeft,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("1.卖家从Steam库存上架；",
                                  style: TextStyle(
                                      height: 3.h, color: AppColors.textGrey)),
                              Text("2.买家付款到CS2GO；",
                                  style: TextStyle(
                                      height: 3.h, color: AppColors.textGrey)),
                              Text("3.买家在CS2GO App内给卖家发起Steam交易报价；",
                                  style: TextStyle(
                                      height: 3.h, color: AppColors.textGrey)),
                              Text("4.卖价回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。",
                                  style: TextStyle(
                                      height: 3.h, color: AppColors.textGrey))
                            ])),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 70.w, right: 70.w, top: 60.h, bottom: 20.h),
                      child: BasicBtn(
                        title: '1/2 继续学习',
                        color: AppColors.primaryBtn,
                        onPressed: () {
                          NavigatorUtils.replaceRoute(
                              context, GuideTwoPageRoute());
                        },
                      ),
                    ),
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
              color: Colours.darker_text,
              fontSize: baseTextSize,
            ),
          ),
        ),
      ),
    );
  }
}
