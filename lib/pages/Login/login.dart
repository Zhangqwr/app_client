
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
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

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class Login extends StatefulWidget {
  final LoginProgressHandler? onResult;

  Login({Key? key, this.onResult}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 26.sp; // 协议文字大小
  Color desTextColor = Color(0xFFB4B9C6);
  final _phoneController = TextEditingController(text: '');
  Color tipsColor = Color(0xff1C1C1C);
  bool isSelected = false;
  bool legalInput = false; // 输入是否合法
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  String savedPhoneNumber =
      SpUtil.getString(Constant.phone)!; //通过手机号判断是验证码登录还是密码登录

  // 登入按钮
  login() {
    if (!isSelected) return toastInfo('请确认已阅读用户协议和隐私协议');
    String inputText = _phoneController.text;
    if (!legalInput || inputText.isEmpty) {
      return toastInfo('请输入正确的手机号');
    }
    //本地没有保存过登录账号，首次登录，验证码登录
    if (savedPhoneNumber.isEmpty) {
      sendCode();
    } else {
      //跟上次登录账号相同，去密码登录
      if (savedPhoneNumber == inputText) {
        final route =
        LoginByPasswordPageRoute(onResult: widget.onResult);
        NavigatorUtils.push(context, route).then((data)=>{
          if (data == 'refresh'){
            savedPhoneNumber =
            SpUtil.getString(Constant.phone)!,
            _phoneController.text = ""
          }
        });
      } else {
        //跟上次登录账号不同，发送验证码
        sendCode();
      }
    }
  }

  void sendCode() async {
    String inputText = _phoneController.text;
    String sendCodePhone = SpUtil.getString(Constant.sendCodePhone)!;
    int localTimer = SpUtil.getInt(Constant.timer)!;
    //倒计时还在继续
    if (localTimer > 2) {
      //没有更换手机号，直接跳转
      if (sendCodePhone == inputText) {
        NavigatorUtils.push(
            context, VerifyCodePageRoute(phoneNumber: inputText,onResult: widget.onResult));
      } else {
        //更换了手机号
        toastInfo('请$localTimer秒后重试!');
      }
      return;
    }
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.sendVerifyCode(
        verifyCodeSendReq: VerifyCodeSendReq(
          (b) => b
            ..phoneNumber = inputText
            ..sendType = 2,
        ),
      );
      if (result.data!.code == 0) {
        SpUtil.putInt(Constant.timer, 59);
        toastInfo('验证码发送成功');
        SpUtil.putString(Constant.sendCodePhone, inputText);
        NavigatorUtils.push(
            context, VerifyCodePageRoute(phoneNumber: inputText,onResult: widget.onResult));
      } else {
        toastInfo('验证码发送失败');
      }
    } catch (e) {}
  }

  @override
  void dispose() {
    super.dispose();
    // _phoneController.dispose();
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;
    var _userModel = Provider.of<UserModel>(context);
    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
      leading: IconButton(
        icon: Icon(Icons.clear, color: Colors.black),
        onPressed: () => Navigator.of(context).pop(),
      ),
      elevation: 5,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: [StretchMode.zoomBackground],
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.loginBg,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                color: Colors.transparent,
                height: navHeight,
              ),
              Container(
                margin:EdgeInsets.only(top:(MediaQuery.of(context).size.height-navHeight)/10),
                width:MediaQuery.of(context).size.width/2,
                child:Image(
                  image: Assets.images.loginLogo,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                margin:EdgeInsets.only(top:20),
                width:MediaQuery.of(context).size.width/2,
                child:Image(
                  image: Assets.images.loginAdvertisement,
                  fit: BoxFit.cover,
                ),
              ),
              SafeArea(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 36.w),
                  child: Column(
                    children: [
                      // 临时登录入口
                      TmpLoginWidget(onResult: widget.onResult, userModel: _userModel,),
                      Container(
                        color: Colors.transparent,
                        height: MediaQuery.of(context).size.height/3, /// /2
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 50, left: 20, right: 20),
                        child: BasicBtn(
                          title: '通过steam登录',
                          color: AppColors.primaryBtn,
                          onPressed: () {
                            String title = Uri.encodeComponent("cs2go");
                            //String u = 'https://steamproxy.net/openid/login?openid.ns=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0&openid.mode=checkid_setup&openid.return_to=http%3A%2F%2Fdurian.test.vs-n.cn%2Fapi%2Flogin%2Fsteam%2Fprocesslogin&openid.realm=http%3A%2F%2Fdurian.test.vs-n.cn%2Fapi%2Flogin%2Fsteam%2Fprocesslogin&openid.identity=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0%2Fidentifier_select&openid.claimed_id=http%3A%2F%2Fspecs.openid.net%2Fauth%2F2.0%2Fidentifier_select';
                            String u = 'https://durian.test.vs-n.cn/api/login/steam';
                            NavigatorUtils.push(
                                context, WebViewPageRoute(title: title, url: u));
                          },
                        ),
                      ),
                      slaText(),
                      Container(
                          margin: EdgeInsets.only(
                            right: 5,
                          ),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                color: Colours.darker_text,
                                fontSize: _slaSize,
                              ),
                              text: '包括',
                              children: [
                                TextSpan(
                                  text: 'cookie条款',
                                  style: TextStyle(
                                      fontSize: _slaSize, color: AppColors.primaryBtn),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      String title = Uri.encodeComponent("cookie条款");
                                      String url = Uri.encodeComponent(
                                          'https://vs-n.cn/privacy_agreement');
                                      NavigatorUtils.push(
                                          context, WebViewPageRoute(title: title, url: url));
                                    },
                                ),
                              ],
                            ),
                          )
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> components = [];
    savedPhoneNumber =
    SpUtil.getString(Constant.phone)!;

    return
      Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: <Widget>[_buildSliverAppBar(context), ...components],
      ),
    );
  }

  // 头部标题
  Widget navWidget() {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 128.w),
      child: Column(
        children: [
          Text(
            '登录页面',
            style: TextStyle(fontSize: 64.sp, fontWeight: FontWeight.w600),
          ),
          Text(
            '未注册手机验证后快速登录',
            style: TextStyle(fontSize: 28.sp, color: desTextColor),
          ),
        ],
      ),
    );
  }

  // 协议文字
  Widget slaText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
            margin: EdgeInsets.only(
              right: 5,
            ),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  color: Colours.darker_text,
                  fontSize: _slaSize,
                ),
                text: '登录或注册即表示您同意',
                children: [

                  TextSpan(
                    text: '隐私协议',
                    style: TextStyle(
                        fontSize: _slaSize, color: AppColors.primaryBtn),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        String title = Uri.encodeComponent("隐私协议");
                        String url = Uri.encodeComponent(
                            'https://vs-n.cn/privacy_agreement');
                        NavigatorUtils.push(
                            context, WebViewPageRoute(title: title, url: url));
                      },
                  ),
                  TextSpan(
                    text: '和',
                    style: TextStyle(
                        fontSize: _slaSize, color: Colours.darker_text),
                  ),
                  TextSpan(
                    text: '用户协议',
                    style: TextStyle(
                        fontSize: _slaSize, color: AppColors.primaryBtn),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        String title = Uri.encodeComponent("用户协议");
                        String url = Uri.encodeComponent(
                            'https://vs-n.cn/user_agreement');
                        NavigatorUtils.push(
                            context, WebViewPageRoute(title: title, url: url));
                      },
                  ),
                ],
              ),
            )
        ),

      ],
    );
  }

  // 顶部标题
  Widget titleText() {
    Widget titleWidget = Container();
    titleWidget = Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 50.h, left: 48.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CS2GO',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: tipsColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
          ],
        ));
    return titleWidget;
  }
}
