
import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/constant.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/utils/common.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';

import 'components/BasicBtn/BasicBtn.dart';
import 'components/CustomInput/CustomInput.dart';

/// 登陆流程处理回调。若user有值，则代表登陆成功
typedef LoginProgressHandler = void Function({Account? user});

class LoginByPasswordPage extends StatefulWidget {
  final LoginProgressHandler? onResult;

  const LoginByPasswordPage({Key? key, this.onResult}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<LoginByPasswordPage> {
  final double baseTextSize = 32.sp; // 输入框文字
  Color desTextColor = const Color(0xFFB4B9C6);
  final _phoneController = TextEditingController(text: '');
  Color tipsColor = const Color(0xff1C1C1C);
  bool legalInput = false; // 输入是否合法
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late UserModel _userModel;
  static Logger logger = Logger();
  String savedPhoneNumber =
      SpUtil.getString(Constant.phone)!; //通过手机号判断是验证码登录还是密码登录

  // 登入按钮
  login() async {
    String inputText = _phoneController.text;
    if (!legalInput || inputText.isEmpty) {
      return toastInfo('请输入正确的密码');
    }
    //密码登录
    String passwd = Common.hashStringSHA256(inputText);
    try {
      final instance = getOpenapi().getLoginApi();
      var user = await instance.loginByPasswd(
        accountLoginByPass: AccountLoginByPass((b) => b
          ..phoneNumber = savedPhoneNumber
          ..passwdHash = passwd),
      );
      if (user.data!.code == 0) {
        _userModel.saveUser(user.data!.data!);
        if (widget.onResult != null) {
          widget.onResult!(user: _userModel.user);
        }else{
          //登录成功，回到首页
          context.router.popUntilRoot();
        }
      } else {
        toastInfo(user.data!.msg.toString());
      }
    } catch (e) {
      logger.e("apiLoginPasswdPost: error ", e);
    }
  }

  @override
  void dispose() {
    super.dispose();
    // _phoneController.dispose();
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
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: 80.h),
                controller: _phoneController,
                autofocus: true,
                textColor: Colours.loginInputColor,
                hintText: '输入密码',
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
                  margin: const EdgeInsets.only(
                    right: 5,
                  ),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: '切换账号',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          SpUtil.remove(Constant.phone);
                          var savedPhoneNumber2 =
                          SpUtil.getString(Constant.phone)!;
                          Navigator.of(context).pop("refresh");
                        },
                      style: const TextStyle(
                        color: Colours.profileText,
                      ),
                    ),
                  )),
              Container(
                margin: EdgeInsets.only(
                  top: 64.w,
                  bottom: 46.w,
                  left: 48.w,
                  right: 48.w,
                ),
                child: BasicBtn(
                  title: '登录',
                  titleColor: legalInput
                      ? Colours.loginTextableColor
                      : Colours.loginTextDisableColor,
                  color: legalInput
                      ? Colours.inputIconColor
                      : Colours.loginBtnDisableColor, // 背景
                  onPressed: login,
                ),
              ),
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
            Text('请输入密码',
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: tipsColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold)),
            Visibility(
              visible: savedPhoneNumber.isNotEmpty,
              //是否保持占位
              maintainState: false,
              child: Container(
                margin: EdgeInsets.only(top: 7.h),
                child: Text(savedPhoneNumber,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: Color(0xff8B8B8B),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ),
          ],
        ));
    return titleWidget;
  }
}
