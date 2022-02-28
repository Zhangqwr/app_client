import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/Login/components/BasicBtn/BasicBtn.dart';
import 'package:cs2go_app/pages/Login/components/CustomInput/CustomInput.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/common.dart';
import 'package:cs2go_app/utils/validate_utils.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

class PasswordSettingPage extends StatefulWidget {
  final phoneNumber;
  final loginToken;

  PasswordSettingPage({Key? key, this.phoneNumber, this.loginToken})
      : super(key: key);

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
  final _inputController = TextEditingController(text: '');
  late UserModel _userModel;

  //设置密码
  setPassword() async {
    // if (!legalInput) {
    //   toastInfo('密码需字母+数字8~16位组合');
    //   return;
    // }
    // String inputPassword = _inputController.text;
    // try {
    //   final instance = getOpenapi().getLoginApi();
    //   var result = await instance.loginByPhone(
    //     accountRegisterBindPhone: AccountRegisterBindPhone((b) => b
    //       ..passwdHash = inputPassword
    //       ..verifyToken = widget.loginToken),
    //   );
    //   if (result.data!.code == 0) {
    //     SpUtil.putString(Constant.phone, widget.phoneNumber);
    //     _userModel.saveUser(result.data!.data!);
    //     Navigator.pop(context);
    //     NavigatorUtils.replaceRoute(
    //         context, IdentificationPageRoute(params: true));
    //   } else {
    //     toastInfo(result.data!.msg.toString());
    //   }
    // } catch (e) {
    //   logger.e("apiLoginPasswdPost: error " + e.toString());
    // }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _inputController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.barBackground,
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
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
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                controller: _inputController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: '请输入密码(字母+数字 8~16位组合)',
                hintColor: AppColors.loginText,
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))
                ],
                inputType: INPUT_TYPE.password,
                onChanged: (String val) {
                  if (ValidateUtils.isCharacterNumberCompose(val)) {
                    setState(() {
                      legalInput = true;
                    });
                  } else {
                    setState(() {
                      legalInput = false;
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
                  titleColor: legalInput
                      ? Colours.loginTextableColor
                      : Colours.loginTextDisableColor,
                  color: legalInput
                      ? Colours.inputIconColor
                      : Colours.loginBtnDisableColor, // 背景
                  onPressed: setPassword,
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 10.h, left: 48.w),
                child: GestureDetector(
                  onTap: () {
                    NavigatorUtils.goBack(context);
                  },
                  child: Text('返回登录',
                      textAlign: TextAlign.left,
                      style: TextStyle(color: Color(0xffFFBB34), fontSize: 17)),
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
        margin: EdgeInsets.only(top: 50.h, left: 48.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('注册账号 - 设置密码',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: tipsColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
            Container(
              margin: EdgeInsets.only(top: 7.h),
              child: Text(widget.phoneNumber,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: Color(0xff8B8B8B),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  )),
            ),
          ],
        ));
    return titleWidget;
  }
}
