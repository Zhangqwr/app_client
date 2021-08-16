import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/constants/dimens.dart';
import 'package:guard/constants/pair.dart';
import 'package:guard/models/account_entity.dart';
import 'package:guard/models/api_result_entity.dart';
import 'package:guard/models/boolean_entity.dart';
import 'package:guard/models/view_model/otp_model.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:guard/widgets/toast.dart';
import 'package:provider/provider.dart';
import 'package:guard/gen/assets.gen.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/routes/routeName.dart';

class AuthToken extends StatefulWidget {
  AuthToken({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _AuthTokenState createState() => _AuthTokenState();
}

class _AuthTokenState extends State<AuthToken> {
  final FocusNode _focusNode = FocusNode();

  StreamSubscription? _subscription;

  final TextEditingController _controller = TextEditingController();
  final List<String> _codeList = ['', '', '', '', '', ''];


  late UserModel _userModel;
  String phoneNumber = "";

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _userModel = Provider.of<UserModel>(context);
    return Scaffold(
        appBar: AppBar(
            centerTitle: true,
            title: Text(
              '令牌验证码',
              style: TextStyle(
                color: Colours.appBar_textColor, //设置字体颜色
                fontSize: Dimens.font_sp18, //设置字体大小
              ),
            ),
            backgroundColor: AppColors.appBackground),
        body: bindFirst());
  }

  // 绑定令牌步骤一
  Widget bindFirst() {
    return Container(
      width: double.infinity, // 宽度占满全屏
      height: double.infinity, // 高度占满全屏
      decoration: BoxDecoration(color: AppColors.appBackground), // 设置背景颜色
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Padding(
            padding: const EdgeInsets.only(top: 30, bottom: 70),
            child: Text(
              '请输入VSN移动令牌验证码',
              style: Style.white14,
            )),
        Center(
          child: Stack(
            children: <Widget>[
              EditableText(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,

                /// 指定键盘外观，仅iOS有效
                keyboardAppearance: Brightness.dark,

                // 隐藏光标与字体颜色，达到隐藏输入框的目的
                cursorColor: Colors.transparent,
                cursorWidth: 0,
                textAlign: TextAlign.center,
                backgroundCursorColor: Colors.transparent,
                style: const TextStyle(color: Colors.transparent),
                onChanged: (v) async {
                  for (var i = 0; i < _codeList.length; i++) {
                    if (i < v.length) {
                      _codeList[i] = v.substring(i, i + 1);
                    } else {
                      _codeList[i] = '';
                    }
                  }
                  if (v.length == _codeList.length) {
                    // 调用请求
                    BooleanDataEntity result = await Repository.checkAuthToken(_codeList.join());

                    if (result.code == 0&&result.data) {
                      toastInfo('验证成功');
                      // for (var i = 0; i < _codeList.length; i++) {
                      //   _codeList[i] = '';
                      // }
                      Navigator.pop(context, true);
                    }else{
                      toastInfo('验证失败');
                    }
                  }
                  setState(() {});
                },
              ),
              Semantics(
                label: '点击输入',
                child: GestureDetector(
                  onTap: () {
                    /// 一直怼，会有概率造成键盘抖动，加一个键盘时候弹出判断
                    if (MediaQuery.of(context).viewInsets.bottom < 10) {
                      final focusScope = FocusScope.of(context);
                      focusScope.unfocus();
                      Future.delayed(Duration.zero,
                              () => focusScope.requestFocus(_focusNode));
                    }
                  },
                  child: Container(
                    key: const Key('vcode'),
                    color: Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                          _codeList.length, (i) => _buildInputWidget(i)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 66.0),
            child: TextButton(
              child: Text('无法获取令牌验证码？',
                style: TextStyle(fontSize: 13, color: AppColors.primaryBtn),
              ),
              onPressed: () async {
                // 跳转到无法获取验证码界面
                NavigatorUtils.pushNamed(context, RouteName.noGetCode);
              }
            ),
          ),
        )
      ]),
    );
  }

  // 验证码输入框
  Widget _buildInputWidget(int p) {
    return Container(
        height: 42.0,
        width: 42.0,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: Border(
                left: BorderSide(color: Colors.transparent, width: 0),
                right: BorderSide(color: Colors.transparent, width: 0),
                top: BorderSide(color: Colors.transparent, width: 0),
                bottom: BorderSide(color: Color(0xFF696B8B), width: 1))),
        child: Text(
          _codeList[p],
          style: TextStyle(color: Colors.white, fontSize: Dimens.font_sp18),
        ));
  }
}
