import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/Login/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/pages/Login/components/CustomInput/CustomInput.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';


class PasswordSettingPage extends StatefulWidget {

  final phoneNumber;
  PasswordSettingPage({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  _PasswordSettingState createState() => _PasswordSettingState();
}


class _PasswordSettingState extends State<PasswordSettingPage> {
  Color cursorColor = Color(0xFFFFBB34);
  Color tipsColor = Color(0xff1C1C1C);
  Color boxBgColor = Color(0xffF6F6F6);
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();
  bool legalInput = false; // 输入是否合法
  final _phoneController = TextEditingController(text: '');


  //修改密码
  updatePassword() async {
    // try {
    //   final instance = getOpenapi().getAccountApi();
    //   var result = await instance.modifyPasswdByPhone(
    //     updatePasswdRequest: UpdatePasswdRequest((b) => b
    //       ..phoneNumber = widget.phoneNumber
    //       ..sendType = 1
    //     ),
    //   );
    //   if (result.data!.code == 0) {
    //   }else{
    //     toastInfo(result.data!.code.toString());
    //   }
    // } catch (e) {
    //   logger.e("apiLoginPasswdPost: error ", e.toString());
    // }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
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
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                controller: _phoneController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: '请输入密码(字母+数字 8~16位组合)',
                hintColor: AppColors.loginText,
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
                ],
                inputType: INPUT_TYPE.password,
                onChanged: (String val) {
                  if (val.isEmpty || val.length < 8) {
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
              Container(
                margin: EdgeInsets.only(
                  top: 64.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: '确认注册',
                  titleColor:  legalInput ? Colours.loginTextableColor : Colours.loginTextDisableColor,
                  color: legalInput ? Colours.inputIconColor : Colours.loginBtnDisableColor, // 背景
                  onPressed: legalInput ? null : updatePassword,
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
            Text('注册账号 - 设置密码',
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

}

