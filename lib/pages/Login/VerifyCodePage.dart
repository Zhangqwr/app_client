import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';

import 'components/BasicBtn/BasicBtn.dart';
import 'components/VerifyBox/VerificationBox.dart';


class VerifyCodePage extends StatefulWidget {
  final String phoneNumber;
  VerifyCodePage({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}


class _LoginState extends State<VerifyCodePage> {
  Color cursorColor = Color(0xFFFFBB34);
  Color tipsColor = Color(0xff1C1C1C);
  Color boxBgColor = Color(0xffF6F6F6);
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  int inputCode = 0;
  Timer? _timer; // 定时对象
  bool changeFlag = false; // 是否正在变动中
  String captchaText = '重新发送';

  // // 发送验证码
  resendVerifycode() async {
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.sendVerifyCode(
        phoneNumberMixin: PhoneNumberMixin((b) => b
          ..phoneNumber = widget.phoneNumber
        ),
      );
      if (result.data!.code == 0) {
         toastInfo('验证码发送成功');
         onTapCaptcha();
      }else{
         toastInfo(result.data!.code.toString());
         //todo 测试重新计时
         onTapCaptcha();
      }
    } catch (e) {
      logger.e("apiLoginPasswdPost: error ", e.toString());
    }
  }

  //登录
  login() async {
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.loginByPhone(
        accountRegisterBindPhone: AccountRegisterBindPhone((b) => b
          ..phoneNumber = widget.phoneNumber
          ..verifyCode = inputCode
          ..sendType = 1
        ),
      );
      if (result.data!.code == 0) {
         toastInfo('验证成功');
         NavigatorUtils.push(context, PasswordSettingPageRoute(phoneNumber:widget.phoneNumber));
         finishTimer();
      }else{
        toastInfo(result.data!.code.toString());
      }
    } catch (e) {
      logger.e("apiLoginPasswdPost: error ", e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    //开始倒计时
    onTapCaptcha();
  }

  @override
  void dispose() {
    finishTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: AppColors.barBackground,
        elevation: 0.0, //去掉阴影效果
      ),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 36.w),
          child: Column(
            children: [
              titleText(),
              Container(
                margin: EdgeInsets.only(
                  top: 80.h,
                  left: 48.w,
                  right: 48.w,
                ),
                height: 45,
                child: VerificationBox(
                  count: 6,
                  showCursor: true,
                  cursorWidth: 2,
                  cursorColor: cursorColor,
                  cursorIndent: 10,
                  cursorEndIndent: 10,
                  borderRadius: 10,
                  onSubmitted: (value){
                    inputCode = int.parse(value);
                    login();
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: 64.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: captchaText,
                  titleColor:  changeFlag ? Colours.loginTextDisableColor : Colours.loginTextableColor,
                  color: changeFlag ? Colours.loginBtnDisableColor : Colours.inputIconColor, // 背景
                  onPressed: changeFlag ? null : resendVerifycode,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // 顶部标题
  Widget titleText() {
    Widget titleWidget = Container();
    titleWidget = Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 50.h,left: 48.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('请输入短信验证码',
                textAlign: TextAlign.left,
                style: TextStyle(color: tipsColor,fontSize: 21,fontWeight: FontWeight.bold)
            ),
            Container(
              margin: EdgeInsets.only(top: 7.h),
              child: Text(widget.phoneNumber,
                  textAlign: TextAlign.left,
                  style: TextStyle(color: Color(0xff8B8B8B),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,)
              ),
            ),
          ],
        )
    );
    return titleWidget;
  }


  // 验证码倒计时
  void onTapCaptcha() async {
    if (changeFlag) return;
    int seconds = 59;
    setState(() {
      changeFlag = true;
      captchaText = '重新发送 (${seconds})';
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      seconds--;
      setState(() {
        captchaText = '重新发送 (${seconds})';
      });
      // 结束
      if (seconds <= 0) {
        timer.cancel();
        _timer = null;
        setState(() {
          changeFlag = false;
          captchaText = '重新发送';
        });
      }
    });
  }

  void finishTimer() {
    _timer?.cancel();
    _timer = null;
  }

}

