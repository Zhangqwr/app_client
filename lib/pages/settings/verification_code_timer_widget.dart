import 'dart:async';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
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

  /// 初始时间（从一个中特定的时间开始，直接开始倒计时）
  final int? initialTime;

  final VerificationCodeTimerCallback? callbackMethod;

  const VerificationCodeTimerWidget(
      {Key? key,
      this.timeMax = 60,
      this.interval = 1,
      this.initialTime,
      this.callbackMethod})
      : super(key: key);

  @override
  _VerificationCodeTimerWidgetState createState() =>
      _VerificationCodeTimerWidgetState();
}

class _VerificationCodeTimerWidgetState
    extends State<VerificationCodeTimerWidget> {
  Timer? _timer;

  /// 初始时间（从一个中特定的时间开始，直接开始倒计时）
  int? _initialTime;

  //倒计时数值
  var _countdownTime = 0;

  @override
  initState() {
    super.initState();
    _initialTime = widget.initialTime;
    if (_initialTime != null && _initialTime! > 0) {
      startCountdown();
    }
    _initialTime = null;
  }

  @override
  Widget build(BuildContext context) {
    return BtnCustomWidget(
      title: handleCodeAutoSizeText(),
      titleColor: AppColors.primaryYellow,
      titleSize: 26.customFit,
      backgroundColor: Colors.transparent,
      disableColor: Colors.transparent,
      titleDisableColor: AppColors.color666,
      onPressed: _timer == null ? btnPress : null,
    );
  }

  /// 点击倒计时按钮
  void btnPress() async {
    // 倒计时已结束
    if (_countdownTime == 0) {
      // 回调等待验证码发送成功
      if (widget.callbackMethod != null) {
        final result = await widget.callbackMethod!();

        // 开始新的倒计时
        if (result == true) {
          startCountdown();
        }
      }
    }
  }

  /// 处理倒计时按钮显示的文案
  String handleCodeAutoSizeText() {
    if (_countdownTime > 0) {
      return '$_countdownTime' + 's';
    } else
      return '重新发送';
  }

  call(timer) {
    if (_countdownTime > 0) {
      setState(() {
        _countdownTime -= widget.interval;
      });
    }
    if (_countdownTime <= 0) {
      cancelTimer();
    }
  }

  //倒计时方法
  startCountdown() {
    _countdownTime = _initialTime != null ? _initialTime! : widget.timeMax;
    startTimer();
    if (mounted) {
      setState(() {});
    }
  }

  void startTimer() {
    if (_timer == null) {
      _timer = Timer.periodic(Duration(seconds: widget.interval), call);
    }
  }

  void cancelTimer({bool? noUpdate}) {
    print("定时器取消了");
    _timer?.cancel();
    _timer = null;
    if (noUpdate != true) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    super.dispose();
    cancelTimer(noUpdate: true);
  }
}

/// 绑定手机号发送验证码
/// countryCode 国家区号
/// phoneNumber 手机号码
Future<bool> sendVerifyCodeByBindPhone(
    {required String countryCode, required String phoneNumber}) async {
  /// 1：绑定手机号；2：换绑手机；
  int sendType = defaultUserModel.user?.phoneNumber == null ? 1 : 2;
  // try {
  //   Response<PackBool> resp = await api.bindPhone(
  //     verifyCodeCheckReq: VerifyCodeCheckReq((b) => b
  //       ..sendType = sendType
  //       ..countryPrefix = countryCode
  //       ..phoneNumber = phone
  //       ..verifyCode = code),
  //   );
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
      toastInfo(S.current.codeVerificationSendError);
      return false;
    }
  } catch (e) {
    toastInfo(S.current.codeVerificationSendError);
    return false;
  }
}
