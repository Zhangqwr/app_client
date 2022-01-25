import 'dart:math';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/common.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

import 'components/BasicBtn/BasicBtn.dart';
import 'components/CustomCheckbox/CustomCheckbox.dart';
import 'components/CustomInput/CustomInput.dart';

const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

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
  late UserModel _userModel;
  static Logger logger = Logger();
  String savedPhoneNumber = SpUtil.getString(Constant.phone)!; //通过手机号判断是验证码登录还是密码登录

  // 登入按钮
  login() async {
    if (!isSelected) return toastInfo('请确认已阅读用户协议和隐私协议');
    String inputText = _phoneController.text;
    if (inputText.isEmpty) {
      return toastInfo(savedPhoneNumber == '' ? '请输入正确的手机号' : '请输入正确的密码');
    }
    //注册，发送验证码
    if(savedPhoneNumber == ''){
      int localTimer = SpUtil.getInt(Constant.timer)!;
      //倒计时还在继续，并且没有更换手机号，直接跳转
      String sendCodePhone = SpUtil.getString(Constant.sendCodePhone)!;
      if(sendCodePhone == inputText && localTimer > 2){
        NavigatorUtils.push(context, VerifyCodePageRoute(phoneNumber: inputText));
        return;
      }
      try {
        final instance = getOpenapi().getLoginApi();
        var result = await instance.sendVerifyCode(
          verifyCodeSendReq: VerifyCodeSendReq((b) => b
            ..phoneNumber = inputText
            ..sendType = 2,
          ),
        );
        if (result.data!.code == 0) {
          SpUtil.putInt(Constant.timer, 59);
          toastInfo('验证码发送成功');
          SpUtil.putString(Constant.sendCodePhone,inputText);
          NavigatorUtils.push(context, VerifyCodePageRoute(phoneNumber: inputText));
        }else {
          toastInfo('验证码发送失败');
          //todo 验证码获取失败，临时跳转
          toastInfo(result.data!.code.toString());
          NavigatorUtils.push(context, VerifyCodePageRoute(phoneNumber: inputText));
        }
      } catch (e) {
        toastInfo('error');
        //todo 验证码获取失败，临时跳转
        NavigatorUtils.push(context, VerifyCodePageRoute(phoneNumber: inputText));
      }
    }else {
      //密码登录
      String passwd = Common.hashStringSHA256(inputText);
      try {
        final instance = getOpenapi().getLoginApi();
        var user = await instance.loginByPasswd(
          accountLoginByPass: AccountLoginByPass((b) => b
            ..phoneNumber = savedPhoneNumber
            ..passwdHash = passwd
           ),
        );
        if (user.data!.code == 0) {
          _userModel.saveUser(user.data!.data!);
        }
        if (widget.onResult != null) {
          widget.onResult!(user: _userModel.user);
        }
      } catch (e) {
        logger.e("apiLoginPasswdPost: error ", e);
      }
    }
  }

  // 登入按钮
  testLogin() async {
    // if (!isSelected) return toastInfo('请确认已阅读用户协议和隐私协议');
    // String userName = _phoneController.text;
    // String captText = "12345678901";
    // if (userName.isEmpty) {
    //   return toastInfo('请输入正确的手机号');
    // }
    //
    // var passwd = Common.hashStringSHA256(captText);
    //
    // try {
    //   final instance = getOpenapi().getLoginApi();
    //   var user = await instance.loginByPhone(
    //     accountRegisterBindPhone: AccountRegisterBindPhone((b) => b
    //       ..phoneNumber = userName
    //       ..passwdHash = passwd
    //       ..sendType = 1
    //       ..verifyCode = 999999),
    //   );
    //   if (user.data!.code == 0) {
    //     _userModel.saveUser(user.data!.data!);
    //   }
    //   if (widget.onResult != null) {
    //     widget.onResult!(user: _userModel.user);
    //   }
    // } catch (e) {
    //   logger.e("apiLoginPasswdPost: error ", e);
    // }
  }

  @override
  Widget build(BuildContext context) {
    _userModel = Provider.of<UserModel>(context);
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
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: savedPhoneNumber == ''? 100.h : 80.h),
                controller: _phoneController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: savedPhoneNumber == ''? '输入手机号':'输入密码',
                hintColor: AppColors.loginText,
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
                ],
                inputType: savedPhoneNumber == ''? INPUT_TYPE.normal : INPUT_TYPE.password,
                onChanged: (String val) {
                  if(savedPhoneNumber == ''){
                    if (val.isEmpty || val.length != 11) {
                      setState(() {
                        legalInput = false;
                      });
                    } else {
                      setState(() {
                        legalInput = true;
                      });
                    }
                  } else {
                    isSelected = true;
                    if (val.isEmpty || val.length < 6) {
                      setState(() {
                        legalInput = false;
                      });
                    } else {
                      setState(() {
                        legalInput = true;
                      });
                    }
                  }
                },
              ),
              Visibility(
                  visible: savedPhoneNumber == '',
                  //是否保持占位
                  maintainState: false,
                  child: slaText()
              ),
              Container(
                margin: EdgeInsets.only(
                  top: 64.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: savedPhoneNumber == ''? '下一步':'登录',
                  titleColor: isSelected && legalInput
                      ? Colours.loginTextableColor
                      : Colours.loginTextDisableColor,
                  color: isSelected && legalInput
                      ? Colours.inputIconColor
                      : Colours.loginBtnDisableColor, // 背景
                  onPressed: login,
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: 20.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: '测试账号一键登录',
                  titleColor: Colours.loginTextableColor,
                  color: Colours.inputIconColor, // 背景
                  onPressed: testLogin,
                ),
              )
            ],
          ),
        ),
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
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              setState(
                () {
                  isSelected = !isSelected;
                },
              );
            },
            child: Container(
              padding: EdgeInsets.only(left: 48.w, right: 10.w,top: 5.h),
              child: CustomCheckbox(
                value: isSelected,
                selectedColor: AppColors.primaryBtn,
                onChanged: (value) {
                  setState(() {
                    isSelected = !isSelected;
                  });
                },
                radius: 6,
                size: 28.sp,
              ),
            )),
        Container(
            margin: EdgeInsets.only(
              right: 5,
            ),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    setState(() {
                      isSelected = !isSelected;
                    });
                  },
                style: TextStyle(
                  color: Colours.profileText,
                  fontSize: _slaSize,
                ),
                text: '登录即同意CS2GO',
                children: [
                  TextSpan(
                    text: '《用户协议》',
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
                  TextSpan(
                    text: '《隐私协议》',
                    style: TextStyle(
                        fontSize: _slaSize, color: AppColors.primaryBtn),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        String title = Uri.encodeComponent("隐私政策");
                        String url = Uri.encodeComponent(
                            'https://vs-n.cn/privacy_agreement');
                        NavigatorUtils.push(
                            context, WebViewPageRoute(title: title, url: url));
                      },
                  ),
                ],
              ),
            ))
      ],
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
            Text(savedPhoneNumber == ''? '登录/注册账号':'请输入密码',
                textAlign: TextAlign.left,
                style: TextStyle(color: tipsColor,fontSize: 21,fontWeight: FontWeight.bold)
            ),
            Visibility(
              visible: savedPhoneNumber != '',
              //是否保持占位
              maintainState: false,
              child: Container(
                margin: EdgeInsets.only(top: 7.h),
                child: Text(savedPhoneNumber,
                    textAlign: TextAlign.left,
                    style: TextStyle(color: Color(0xff8B8B8B),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,)
                ),
              ),
            ),
          ],
        )
    );
    return titleWidget;
  }


}
