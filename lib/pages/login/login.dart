import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/steam_link.dart';
import 'package:cs2go_app/env_config.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:cs2go_app/env_config.dart';

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class Login extends StatefulWidget {
  final LoginProgressHandler? onResult;

  const Login({Key? key, this.onResult}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 22.sp; // 协议文字大小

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

  @override
  Widget build(BuildContext context) {
    var _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 底部背景
          Container(
              decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: Assets.images.loginBg,
              fit: BoxFit.cover,
            ),
          )),
          // 功能区
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  // 顶部导航
                  Container(
                    color: Colors.transparent,
                    height: navBarHeight(context),
                    child: AppBar(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      leading: IconButton(
                        icon: const Icon(Icons.clear, color: Colors.black),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 168.h,
                  ),
                  Center(
                    child: Image(
                      image: Assets.images.loginLogo,
                      fit: BoxFit.cover,
                      width: 300.w,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // Center(
                  //   child: Image(
                  //     image: Assets.images.loginAdvertisement,
                  //     fit: BoxFit.cover,
                  //     width: 300.w,
                  //   ),
                  // ),
                  // 临时登录入口
                  if (Env.appEnv=="debug") TmpLoginWidget(
                      onResult: widget.onResult,
                      userModel: _userModel,
                    ),

                  Expanded(child: Container()),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 70.w, vertical: 15),
                    child: BtnCustomWidget(
                        title: S.current.loginBySteam,
                        titleColor: AppColors.colorFFF,
                        titleSize: 14,
                        minHeight: 40,
                        onPressed: () async {
                          String title = Uri.encodeComponent("cs2go");
                          //String u = 'https://steamproxy.net/openid/login?openid.ns=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0&openid.mode=checkid_setup&openid.return_to=http%3A%2F%2Fdurian.test.vs-n.cn%2Fapi%2Log.din%2Fsteam%2Fprocesslogin&openid.realm=http%3A%2F%2Fdurian.test.vs-n.cn%2Fapi%2Log.din%2Fsteam%2Fprocesslogin&openid.identity=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0%2Fidentifier_select&openid.claimed_id=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0%2Fidentifier_select';
                          NavigatorUtils.push(
                            context,
                            WebViewPageRoute(
                                title: title,
                                url: SteamLink.login,
                                token: null,
                                initialCookies: null),
                          );
                        }),
                    // child: BasicButton(
                    //   title: S.current.loginBySteam,
                    //   color: AppColors.primaryYellow,
                    //   ,
                    // ),
                  ),
                  _buildAgreementWidget(),
                  SizedBox(
                    height: 140.h,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*
  创建底部协议组件
   */
  Widget _buildAgreementWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 70.w),
      child: RichText(
        textAlign: TextAlign.start,
        text: TextSpan(
          style: TextStyle(
            color: AppColors.color666,
            fontSize: _slaSize,
          ),
          children: [
            const TextSpan(text: '登录或注册即表示您同意'),
            TextSpan(
              text: '隐私协议',
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  String title = Uri.encodeComponent("隐私协议");
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/privacy_agreement');
                  NavigatorUtils.push(
                      context,
                      WebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
            const TextSpan(text: '和'),
            TextSpan(
              text: '用户协议',
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  String title = Uri.encodeComponent("用户协议");
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/user_agreement');
                  NavigatorUtils.push(
                      context,
                      WebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
            const TextSpan(text: '包括'),
            TextSpan(
              text: 'cookie条款',
              style:
                  TextStyle(fontSize: _slaSize, color: AppColors.primaryYellow),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  String title = Uri.encodeComponent("cookie条款");
                  String url =
                      Uri.encodeComponent('https://vs-n.cn/privacy_agreement');
                  NavigatorUtils.push(
                      context,
                      WebViewPageRoute(
                          title: title,
                          url: url,
                          token: null,
                          initialCookies: SteamUtils.getSteamCookies()));
                },
            ),
          ],
        ),
      ),
    );
  }
}
