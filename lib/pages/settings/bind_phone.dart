import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';

import '../../constants/colors.dart';
import '../../utils/screen.dart';
import '../components/CustomInput/CustomInput.dart';

class BindPhonePage extends StatefulWidget {
  const BindPhonePage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _BindPhonePageState createState() => _BindPhonePageState();
}


class _BindPhonePageState extends State<BindPhonePage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool legalInput = false;
  bool legalCode = false;
  bool isBusy = false;
  static Logger logger = Logger();
  final _phoneController = TextEditingController(text: '');
  final _codeController = TextEditingController(text: '');

  Future<bool> bindPhone(String? phone,String? code,String? countryCode) async {
    // TODO: 国际化验证标准
    if(phone==null || phone.length<11){
      toastInfo("请输入正确手机号");
      return false;
    }
    if(countryCode==null || countryCode.length<2){
      toastInfo("请选择正确国家区码");
      return false;
    }
    if(code==null || code.length<6){
      toastInfo("请输入正确验证码");
      return false;
    }

    final api = getOpenapi().getAccountApi();
    try {
      Response<PackBool> resp = await api.bindPhone(
        bindPhoneReq: BindPhoneReq((b) => b
          ..phoneNumber = phone
          ..verifyCode = int.tryParse(code)
          ..countryCode = countryCode
          ..sendType = 6
        ),
      );
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        toastInfo("绑定手机号成功");
        return true;
      }
    } catch (e) {
      Flog(e);
    }
    return false;
  }

  // 发送验证码
  Future<bool> resendVerifycode() async {
    final cm = WebviewCookieManager();
    final gotCookies =
    await cm.getCookies('https://steamcommunity.com');
    try {
      final instance = getOpenapi().getLoginApi();
      var result = await instance.sendVerifyCode(
        verifyCodeSendReq: VerifyCodeSendReq(
              (b) => b
            ..phoneNumber = _phoneController.text
            ..sendType = 6,
        ),
      );
      if (result.data!.code == 0) {
        toastInfo("验证码已发送");
        return true;
      } else {
        toastInfo("验证码发送失败");
        return false;
      }
    } catch (e) {
      toastInfo("验证码发送失败");
      logger.e("apiLoginPasswdPost: error ", e.toString());
      return false;
    }
  }

  Future<bool> nullFunc() async {
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        key: scaffoldKey,
        appBar: AppBar(
          title: const Text("绑定手机"),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: buildBody(context)
        );
  }

  Widget buildBody(BuildContext context) {
    return SafeArea(
      child:
      Column(
        children: [
          /// 提示信息
          Container(
            alignment: Alignment.center,
            color: Colors.black,
            height: 30,
            child: const Text(
              "将用于通知您的账号和交易信息",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding:EdgeInsets.only(left:30.w,right:30.w),
            child: Row(
                children:<Widget>[
                  const Expanded(
                    child: Text("+86"),
                    flex: 2,
                  ),
                  Expanded(
                    child:
                    CustomInput(
                      keyboardType: TextInputType.phone,
                      // margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                      controller: _phoneController,
                      autofocus: true,
                      textColor: AppColors.loginInputColor,
                      hintText: '输入您的手机号',
                      hintColor: AppColors.textGrey,
                      underLineColor: AppColors.textGrey,
                      inputFormatters: [
                        FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
                      ],
                      inputType: INPUT_TYPE.normal,

                      onChanged: (String val) {
                        if (val.isEmpty || val.length < 11) {
                          setState(() {
                            legalInput = false;
                          });
                        } else {
                          setState(() {
                            legalInput = true;
                          });
                        }
                      },
                    ),
                    flex: 9,
                  )
                ]
            ),
          ),
      Padding(
        padding:EdgeInsets.only(left:30.w,right:30.w),
        child:
        Row(
              children:<Widget>[
                const Expanded(
                  child: Text("验证码"),
                  flex: 2,
                ),
                Expanded(
                  child:
                  CustomInput(
                    keyboardType: TextInputType.number,
                    // margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                    controller: _codeController,
                    autofocus: true,
                    textColor: AppColors.loginInputColor,
                    captchaColor:AppColors.primaryYellow,
                    hintText: '输入验证码',
                    hintColor: AppColors.textGrey,
                    underLineColor: AppColors.textGrey,
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
                    ],
                    inputType: INPUT_TYPE.captcha,
                    onTapCaptcha: (int s){
                      if(_phoneController.text.length<11){
                        toastInfo("请输入正确手机号");
                        return nullFunc();
                      }
                      return resendVerifycode();
                    },
                    onChanged: (String val) {
                      if (val.isEmpty || val.length < 6) {
                        setState(() {
                          legalCode = false;
                        });
                      } else {
                        setState(() {
                          legalCode = true;
                        });
                      }
                    },
                  ),
                  flex: 9,
                ),
              ]
          ),),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 30),
            child: Column(
              children: <Widget>[
                BasicBtn(
                    title: '确认绑定',
                    titleColor: legalInput && legalCode
                        ? AppColors.loginText
                        : AppColors.loginTextDisableColor,
                    color: legalInput && legalCode
                        ? AppColors.inputIconColor
                        : AppColors.loginBtnDisableColor, // 背景
                    onPressed: () async {
                      // 手机号验证码绑定新手机
                      bool rs = await bindPhone(_phoneController.text, _codeController.text, "86");
                      if(rs){
                        var model = Provider.of<UserModel>(context);
                        model.refreshUserInfo();
                        Navigator.of(context).pop();
                      }
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
