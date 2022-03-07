import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/timer_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

import 'components/BasicBtn/BasicBtn.dart';
import 'components/VerifyBox/VerificationBox.dart';

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class VerifyCodePage extends StatefulWidget {
  final String phoneNumber;
  final LoginProgressHandler? onResult;
  const VerifyCodePage({Key? key, required this.phoneNumber, this.onResult})
      : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<VerifyCodePage> {
  Color cursorColor = const Color(0xFFFFBB34);
  Color tipsColor = const Color(0xff1C1C1C);
  Color boxBgColor = const Color(0xffF6F6F6);
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  int inputCode = 0;
  bool changeFlag = false; // 是否正在变动中
  String captchaText = '重新发送';
  late UserModel _userModel;
  double boxSize = 0;

  // 发送验证码
  resendVerifycode() async {
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.sendVerifyCode(
        verifyCodeSendReq: VerifyCodeSendReq(
          (b) => b
            ..phoneNumber = widget.phoneNumber
            ..sendType = 2,
        ),
      );
      if (result.data!.code == 0) {
        toastInfo('验证码发送成功');
        TimerUtils.updateTotalTime(59);
        changeFlag = true;
      } else {
        toastInfo(result.data!.code.toString());
      }
    } catch (e) {
      logger.e("apiLoginPasswdPost: error ", e.toString());
    }
  }

  //登录
  loginByCode() async {
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.loginByVerifyCode(
        verifyCodeCheckReq: VerifyCodeCheckReq((b) => b
          ..phoneNumber = widget.phoneNumber
          ..verifyCode = inputCode
          ..sendType = 2),
      );
      if (result.data!.code == 0) {
        // TimerUtils.finishTimer();
        SpUtil.putString(Constant.phone, widget.phoneNumber);
        _userModel.saveUser(result.data!.data!);
        if (widget.onResult != null) {
          widget.onResult!(user: _userModel.user);
        } else {
          //登录成功，回到首页
          context.router.popUntilRoot();
        }
      } else {
        //特定错误码,返回10004,首次注册，需要设置密码
        if (result.data!.code == 10004) {
          // TimerUtils.finishTimer();
          String token = result.data!.msg!;
          NavigatorUtils.replaceRoute(
              context,
              PasswordSettingPageRoute(
                  phoneNumber: widget.phoneNumber, loginToken: token));
        } else {
          toastInfo(result.data!.msg.toString());
        }
      }
    } catch (e) {
      logger.e("apiLoginPasswdPost: error " + e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    //开始倒计时
    int localTimer = SpUtil.getInt(Constant.timer)!;
    localTimer = localTimer == 0 ? 59 : localTimer;
    changeFlag = localTimer > 0 ? true : false;
    TimerUtils.updateTotalTime(localTimer);
    TimerUtils.setOnTimerTickCallback((millisUntilFinished) {
      changeCaptText(millisUntilFinished);
    });
  }

  @override
  void dispose() {
    TimerUtils.finishTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _userModel = Provider.of<UserModel>(context);
    boxSize = calculateBoxItemSize();
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
                height: boxSize,
                child: VerificationBox(
                  count: 6,
                  itemWidget: boxSize,
                  showCursor: true,
                  cursorWidth: 2,
                  cursorColor: cursorColor,
                  cursorIndent: 10,
                  cursorEndIndent: 10,
                  borderRadius: 10,
                  onSubmitted: (value) {
                    inputCode = int.parse(value);
                    loginByCode();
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
                  titleColor: changeFlag
                      ? AppColors.loginTextDisableColor
                      : AppColors.loginText,
                  color: changeFlag
                      ? AppColors.loginBtnDisableColor
                      : AppColors.inputIconColor, // 背景
                  onPressed: changeFlag ? null : resendVerifycode,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  double calculateBoxItemSize() {
    double parentMargin = 36.w * 2;
    double leftRightMargin = 48.w * 2;
    double boxMargin = 26.w * 5;
    final double itemWidth = (MediaQuery.of(context).size.width -
            parentMargin -
            leftRightMargin -
            boxMargin) /
        6;
    return itemWidth;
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
            Text('请输入短信验证码',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: tipsColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
            Container(
              margin: EdgeInsets.only(top: 7.h),
              child: Text(widget.phoneNumber,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: Color(0xff8B8B8B),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
            ),
          ],
        ));
    return titleWidget;
  }

  void changeCaptText(int seconds) async {
    setState(() {
      captchaText = '重新发送 ($seconds)';
      if (seconds <= 0) {
        changeFlag = false;
        captchaText = '重新发送';
      }
    });
  }
}
