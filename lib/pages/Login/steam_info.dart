import 'package:auto_route/annotations.dart';
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/tmp_login_widget.dart';
import 'package:cs2go_app/pages/webView/index.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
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
  const SteamInfoPage(@QueryParam("accountInfo") this.accountInfo,{Key? key, this.params}) : super(key: key);
  final params;
  final Account? accountInfo;

  @override
  _SteamInfoPageState createState() => _SteamInfoPageState();
}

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
    // _phoneController.dispose();
  }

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

  ImageProvider avatar_url(String url) {
    if (url.isEmpty) {
      return AssetImage(Assets.images.home.headPic.path);
    }
    return NetworkImage(url);
  }

  /// 创建钱包相关视图
  Widget buildWalletWidget(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Expanded(
        child: Container(
            child:Column(
              children: <Widget>[
                Container(
                    child:
                    Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text("Steam 交易链接"),
                              (_userModel.user!.steamTradeUrl !=null && _userModel.user!.steamTradeUrl!="")?
                              Text("已获取"):
                              TextButton(
                                style:ButtonStyle(
                                    textStyle: MaterialStateProperty.all(TextStyle(
                                      decoration: TextDecoration.underline,
                                    )),
                                    foregroundColor: MaterialStateProperty.all(Colors.black)),
                                onPressed: () {
                                  String title = Uri.encodeComponent("STEAM");
                                  String url2 = 'https://steamcommunity.com/profiles/' +
                                      _userModel.user!.steamId +
                                      '/tradeoffers/privacy';
                                  String url3 = Uri.encodeComponent(url2);
                                  NavigatorUtils.push(
                                      context, WebViewPageRoute(title: title, url: url3)).then((data) => {
                                    if (data == 'refresh'){
                                      _userModel.refreshUserInfo()
                                    }
                                  });
                                },
                                child: Text('获取'),
                              ),

                            ],
                          ),
                          TextField(
                              controller: TextEditingController(text: _userModel.user!.steamTradeUrl),
                              decoration: const InputDecoration(hintText: '交易链接')
                          ),

                        ]
                    )
                ),
                Container(
                    child:
                    Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text("Steam API KEY"),
                              (_userModel.user!.steamApiKey !=null && _userModel.user!.steamApiKey!="")?
                              Text("已获取"):
                              TextButton(
                                style:ButtonStyle(
                                    textStyle: MaterialStateProperty.all(TextStyle(
                                      decoration: TextDecoration.underline,
                                    )),
                                    foregroundColor: MaterialStateProperty.all(Colors.black)),
                                onPressed: () {
                                  String title = Uri.encodeComponent("STEAM");
                                  String url = Uri.encodeComponent(
                                      'https://steamcommunity.com/dev/apikey');
                                  NavigatorUtils.push(
                                      context, WebViewPageRoute(title: title, url: url)).then((data) => {
                                    if (data == 'refresh'){
                                      _userModel.refreshUserInfo()
                                    }
                                  });
                                },
                                child: Text('获取'),
                              ),

                            ],
                          ),
                          TextField(
                              controller: TextEditingController(text: _userModel.user!.steamApiKey),
                              decoration: const InputDecoration(hintText: 'api key')
                          ),
                        ]
                    )
                ),
                Container(
                    child:
                    Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text("Steam 库存公开："),
                              (_userModel.user!.steamTradeUrl !=null && _userModel.user!.steamTradeUrl != "")?
                              Text("已公开"):
                              TextButton(
                                style:ButtonStyle(
                                    textStyle: MaterialStateProperty.all(TextStyle(
                                      decoration: TextDecoration.underline,
                                    )),
                                    foregroundColor: MaterialStateProperty.all(Colors.black)),
                                onPressed: () {
                                  String title = Uri.encodeComponent("STEAM");
                                  String url = Uri.encodeComponent(
                                      'https://steamcommunity.com/profiles/'+_userModel.user!.steamId+'/edit/settings');

                                  NavigatorUtils.push(
                                      context, WebViewPageRoute(title: title, url: url));

                                },
                                child: Text('设置公开'),
                              ),

                            ],
                          ),
                          CustomInput(

                          )

                        ]
                    )
                )
              ],
            )
        )
    );

  }

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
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
                      color: Colors.transparent,
                      height: navBarHeight(context),
                      child: Text("请在交易前完成以下设置")
                    ),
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
                                      image: avatar_url(
                                        _userModel.avatar,
                                      ),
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
                                          _userModel.showName,
                                          style: TextStyle(
                                              color: Colors.black, fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                          child: Text(
                                            "steam id: " + _userModel.user!.steamId,
                                            style:
                                            TextStyle(color: Colors.black, fontSize: 9),
                                          ))
                                    ],
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                buildWalletWidget(context),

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
        width:double.infinity,
        child:RichText(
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
