import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getuuid/flutter_getuuid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/models/account_entity.dart';
import 'package:guard/models/otp_auth.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/pages/Login/AuthToken.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:guard/repositorys/src/common.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:guard/routes/routers.gr.dart';
import 'package:provider/provider.dart';
import 'package:sp_util/sp_util.dart';
import 'components/BasicBtn/BasicBtn.dart';
import 'components/CustomCheckbox/CustomCheckbox.dart';
import 'components/CustomInput/CustomInput.dart';
import 'package:guard/widgets/toast.dart';
import 'package:flutter/services.dart';

const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

class Login extends StatefulWidget {
  Login({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final double baseTextSize = 32.sp; // 输入框文字
  final double _slaSize = 26.sp; // 协议文字大小
  Color desTextColor = Color(0xFFB4B9C6);
  final _phoneController = TextEditingController();
  final _captchaController = TextEditingController();
  Color btnDisableColor = Color(0xffAFD1FC); // 禁用按钮颜色
  bool isSelected = false; // 协议勾选
  bool legalUsername = false; // 用户名合法
  bool legalPassword = false; // 密码合法
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late UserModel _userModel;
  late List<OtpAuth> _list;

  // 登入按钮
  login() async {
    // List<OtpAuth> tokenList = Provider.of<OtpModel>(context).list;
    String uuid = getRandomString(16);  //await FlutterGetuuid.platformUid;
    if (!isSelected) return toastInfo('请确认已阅读用户协议和隐私协议');
    String userName = _phoneController.text;
    String captText = _captchaController.text;
    if (userName.isEmpty) {
      return toastInfo('请输入正确的用户名');
    }
    if (captText.isEmpty) {
      return toastInfo('请输入正确的密码');
    }
    var passwd = Common.hashStringSHA256(captText);

    AccountEntity user = await Repository.login(userName, passwd,uuid);
    if (user.code == 0) {
      _userModel.saveTempUser(user.data!);

      // 如果该账号有绑定令牌，必须经过令牌验证（本机如果有该令牌则不用）
      if(user.data!.guard){
        bool flag = false;
        if(_list.length>0){
          for(int i =0;i<_list.length;i++){
            // TODO: 暂时用email，需要改成令牌唯一的识别字段
            if(_list[i].label==user.data!.email){
              flag = true;
              break;
            }
          }
        }
        if(!flag){
          final result = await Navigator.push(
            context,
            // We'll create the SelectionScreen in the next step!
            new MaterialPageRoute(builder: (context) => new AuthToken()),
          );
          if(result){
            _userModel.saveUser(user.data!);
            NavigatorUtils.goBack(context);
          }
        }else{
          _userModel.saveUser(user.data!);
          NavigatorUtils.goBack(context);
        }

      }else{
        _userModel.saveUser(user.data!);
        NavigatorUtils.goBack(context);
      }

    }
  }

  @override
  Widget build(BuildContext context) {
    String spOptKey = 'loc_opt_list';

    _list = SpUtil.getObjList(
        spOptKey, (v) => OtpAuth.fromJson(v as Map<String, dynamic>))!;
    _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("登录"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 48.w),
          child: Column(
            children: [
              ///navWidget(),
              CustomInput(
                keyboardType: TextInputType.text,
                margin: EdgeInsets.only(bottom: 30.w, top: 150.h),
                controller: _phoneController,
                autofocus: true,
                textColor: Colors.white,
                hintText: '请输入VSN账号',
                hintColor: AppColors.loginText,
                inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r"[\s]*$"))],
                inputType: INPUT_TYPE.normal,
                onChanged: (String val) {
                  if (val.isEmpty || val.length < 5) {
                    setState(() {
                      legalUsername = false;
                    });
                  } else {
                    setState(() {
                      legalUsername = true;
                    });
                  }
                },
              ),
              CustomInput(
                keyboardType: TextInputType.text,
                controller: _captchaController,
                hintText: '请输入密码',
                hintColor: AppColors.loginText,
                textColor: Colors.white,
                inputType: INPUT_TYPE.password,
                inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r"\s"))],
                onChanged: (String val) {
                  if (val.isEmpty || val.length < 6) {
                    setState(() {
                      legalPassword = false;
                    });
                  } else {
                    setState(() {
                      legalPassword = true;
                    });
                  }
                },
              ),
              slaText(),
              Container(
                margin: EdgeInsets.only(top: 64.w, bottom: 46.w,left: 48.w,right: 48.w),
                child: BasicBtn(
                  title: '登录',
                  titleColor: isSelected && legalUsername && legalPassword
                      ? Colors.black
                      : AppColors.disabledBtnText,
                  color: isSelected && legalUsername && legalPassword
                      ? AppColors.primaryBtn
                      : AppColors.disabledBtn, // 背景
                  onPressed: login,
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
          onTap: (){
            setState(() {
              isSelected = !isSelected;
            });
          },
          child:Container(
              padding: EdgeInsets.only( top: 50.h,left:48.w,right:30.w),
              child:CustomCheckbox(
                value: isSelected,
                selectedColor: AppColors.primaryBtn,
                onChanged: (value) {
                  setState(() {
                    isSelected = !isSelected;
                  });
                },
                radius: 50,
                size: _slaSize,
              ),
          )
        ),
        Container(
            margin: EdgeInsets.only(right: 5, top: 50.h,),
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
                  color: AppColors.loginText,
                  fontSize: _slaSize,
                ),
                text: '我已阅读',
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
                  TextSpan(text: '和'),
                  TextSpan(
                    text: '《隐私政策》',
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
}
