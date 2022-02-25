import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class TmpLoginWidget extends StatefulWidget {
  const TmpLoginWidget({Key? key}) : super(key: key);

  @override
  _TmpLoginWidgetState createState() => _TmpLoginWidgetState();
}

class _TmpLoginWidgetState extends State<TmpLoginWidget> {
  final FocusNode _focusNode = FocusNode();
  late TextEditingController _controller;

  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            keyboardType: TextInputType.number,
            controller: _controller,
            style: TextStyle(color: Colors.blue),
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: '用户id',
            ),
            onEditingComplete: () {
              print('onEditingComplete');
            },
            onChanged: (v) {
              print('onChanged:' + v);
            },
            onSubmitted: (v) {
              FocusScope.of(context).requestFocus(_focusNode);
              print('onSubmitted:' + v);
              _controller.clear();
            },
          ),
          BtnCustomWidget(
            title: '登录',
            padding: EdgeInsets.all(16),
            onPressed: () {},
          )
        ],
      ),
    );
  }

  //登录
  loginByCode() async {
    // try {
    //   final instance = getOpenapi().getLoginApi();
    //   var result = await instance.anyo
    //   var result = await instance.loginByVerifyCode(
    //     verifyCodeCheckReq: VerifyCodeCheckReq((b) => b
    //       ..phoneNumber = widget.phoneNumber
    //       ..verifyCode = inputCode
    //       ..sendType = 2),
    //   );
    //   if (result.data!.code == 0) {
    //     // TimerUtils.finishTimer();
    //     SpUtil.putString(Constant.phone, widget.phoneNumber);
    //     _userModel.saveUser(result.data!.data!);
    //     if (widget.onResult != null) {
    //       widget.onResult!(user: _userModel.user);
    //     }else{
    //       //登录成功，回到首页
    //       context.router.popUntilRoot();
    //     }
    //   } else {
    //     //特定错误码,返回10004,首次注册，需要设置密码
    //     if (result.data!.code == 10004) {
    //       // TimerUtils.finishTimer();
    //       String token = result.data!.msg!;
    //       NavigatorUtils.replaceRoute(
    //           context,
    //           PasswordSettingPageRoute(
    //               phoneNumber: widget.phoneNumber, loginToken: token));
    //     } else {
    //       toastInfo(result.data!.msg.toString());
    //     }
    //   }
    // } catch (e) {
    //   logger.e("apiLoginPasswdPost: error " + e.toString());
    // }
  }
}
