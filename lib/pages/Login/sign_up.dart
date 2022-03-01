
import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/tmp_login_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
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

class SignUpPage extends StatefulWidget {
  const SignUpPage(@QueryParam("accountInfo") this.accountInfo,{Key? key, this.params}) : super(key: key);
  final params;
  final PackAccount? accountInfo;

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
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

  // 注册按钮
  signup() {
    // if (!isSelected) return toastInfo('请确认已阅读用户协议和隐私协议');
    // String inputText = _phoneController.text;
    // if (!legalInput || inputText.isEmpty) {
    //   return toastInfo('请输入正确的手机号');
    // }
    // //本地没有保存过登录账号，首次登录，验证码登录
    // if (savedPhoneNumber.isEmpty) {
    //   sendCode();
    // } else {
    //   //跟上次登录账号相同，去密码登录
    //   if (savedPhoneNumber == inputText) {
    //     final route =
    //     LoginByPasswordPageRoute(onResult: widget.onResult);
    //     NavigatorUtils.push(context, route).then((data)=>{
    //       if (data == 'refresh'){
    //         savedPhoneNumber =
    //         SpUtil.getString(Constant.phone)!,
    //         _phoneController.text = ""
    //       }
    //     });
    //   } else {
    //     //跟上次登录账号不同，发送验证码
    //     sendCode();
    //   }
    // }
  }

  @override
  void dispose() {
    super.dispose();
  }
  // 头像组件高度
  double avatarHeight = 100;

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
                width: avatarHeight,
                height: avatarHeight,
                child: ClipOval(
                  child: NetImage(
                    fit: BoxFit.cover,
                    placeholder: Assets.images.my.defaultAvatar,
                    url: widget.accountInfo!.data!.steamAvatarUrl,
                  ),
                ),
              ),
              Container(
                margin:EdgeInsets.only(top:(MediaQuery.of(context).size.height-navHeight)/10),
                width:MediaQuery.of(context).size.width/2,
                child:Text(widget.accountInfo!.data!.steamName??""),
              ),
              Container(
                margin:EdgeInsets.only(top:20),
                width:MediaQuery.of(context).size.width/2,
                child:Text("注册时间："+(widget.accountInfo!.data!.steamCreateTime.toString())),
              ),
              SafeArea(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 36.w),
                  child: Column(
                    children: [
                      Container(
                        color: Colors.transparent,
                        height: MediaQuery.of(context).size.height/2,
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 50, left: 20, right: 20),
                        child: BasicBtn(
                          title: '确认注册',
                          color: AppColors.primaryBtn,
                          onPressed: () {
                            toastInfo("注册");
                            // NavigatorUtils.push(
                            //     context, WebViewPageRoute(title: title, url: u));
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
