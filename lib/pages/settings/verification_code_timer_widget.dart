import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/packages/counter/src/counter.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

typedef VerificationCodeTimerCallback = Future<bool> Function();

/// 发送验证码倒计时模块
class VerificationCodeTimerWidget extends StatefulWidget {
  /// 倒计时时间
  final int timeMax;

  /// 倒计时间隔
  final int interval;

  final String keyCounter;

  final VerificationCodeTimerCallback? callbackMethod;

  const VerificationCodeTimerWidget(
      {Key? key,
      this.timeMax = 60,
      this.interval = 1,
      this.callbackMethod,
      required this.keyCounter})
      : super(key: key);

  @override
  _VerificationCodeTimerWidgetState createState() =>
      _VerificationCodeTimerWidgetState();
}

class _VerificationCodeTimerWidgetState
    extends State<VerificationCodeTimerWidget> {
  /// 需要重新发送
  bool needSendAgain = false;

  /// 倒计时组件关联的Key（重新发送，主动刷新需要用到）
  GlobalKey _keyCounter = GlobalKey();

  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildCounter(context, widget.keyCounter);
  }

  /// 倒计时
  Widget _buildCounter(BuildContext context, String id) {
    final builder = (String text) => BtnCustomWidget(
          title: text,
          titleColor: AppColors.primaryYellow,
          titleSize: 26.customFit,
          backgroundColor: Colors.transparent,
          disableColor: Colors.transparent,
          titleDisableColor: AppColors.color666,
          onPressed: needSendAgain == true ? btnPress : null,
        );
    return Counter(
      key: _keyCounter,
      id: id,
      seconds: widget.timeMax,
      onExpired: () {},
      builder: (context, second) {
        print(second);
        if (second == null) {
          return builder("");
        }
        if (second < 0) {
          needSendAgain = true;
          return builder('重新发送');
        }
        needSendAgain = false;
        return builder("${second}s");
      },
    );
  }

  /// 点击倒计时按钮
  void btnPress() async {
    // 判断倒计时是否有效
    final counterEffective =
        await Counter.counterIsEffective(id: widget.keyCounter);
    // 倒计时无效
    if (counterEffective == false) {
      // 回调等待验证码发送成功
      if (widget.callbackMethod != null) {
        final result = await widget.callbackMethod!();

        // 开始新的倒计时
        if (result == true) {
          if (mounted) {
            setState(() {
              _keyCounter = GlobalKey();
            });
          }
        }
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}

/// 绑定手机号发送验证码
/// countryCode 国家区号
/// phoneNumber 手机号码
Future<bool> sendVerifyCodeByBindPhone(
    {required String countryCode, required String phoneNumber}) async {
  /// 1：绑定手机号；2：换绑手机；
  int sendType = defaultUserModel.user?.phoneNumber == null ? 1 : 2;
  try {
    final instance = BaseNetWork.instance.openapi.getLoginApi();
    var result = await instance.sendVerifyCode(
      verifyCodeSendReq: VerifyCodeSendReq((b) => b
        ..sendType = sendType
        ..countryPrefix = countryCode
        ..phoneNumber = phoneNumber),
    );
    if (result.data!.code == 0) {
      toastInfo(S.current.codeVerificationHadSend);
      return true;
    } else {
      toastInfo(result.data?.msg ?? S.current.codeVerificationSendError);
      return false;
    }
  } catch (e) {
    toastInfo(e.asErrorString());
    return false;
  }
}
