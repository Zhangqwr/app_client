import 'dart:async';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 输出框风格类型
enum INPUT_TYPE {
  /// 普通类型
  normal,
  close,

  /// 验证码
  captcha,

  /// 自定义
  custom,

  // 密码输入框
  password,
}

class CustomInput extends StatefulWidget {
  const CustomInput({
    Key? key,
    this.controller,
    this.inputFormatters,
    this.hintText,
    this.hintColor,
    this.textColor,
    this.autofocus,
    this.onChanged,
    this.rightCustom,
    this.keyboardType,
    this.inputType = INPUT_TYPE.normal,
    this.margin,
    this.onTapCaptcha,
    this.captchaColor,
    this.underLineColor,
  }) : super(key: key);

  final TextEditingController? controller;

  /// 输入框类型
  final INPUT_TYPE? inputType;

  /// 字体颜色
  final Color? textColor;

  /// 提示的字体颜色
  final Color? hintColor;

  /// 提示内容
  final String? hintText;

  /// 验证码按钮文字颜色
  final Color? captchaColor;

  /// 下划线颜色
  final Color? underLineColor;

  /// 验证规则
  final List<TextInputFormatter>? inputFormatters;

  /// 是否自动聚集光标
  final bool? autofocus;

  /// 右侧自定义组件
  final Widget? rightCustom;

  /// 验证码点击事件
  final Future<bool> Function(int value)? onTapCaptcha;

  /// 输入框内容改变后事件
  final void Function(String value)? onChanged;

  /// 键盘弹起类型，默认纯数字
  final TextInputType? keyboardType;

  /// 外层边距距离
  final EdgeInsetsGeometry? margin;

  @override
  _CustomInputState createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  TextEditingController? _controller;
  double baseTextSize = 28.sp;
  Color desTextColor = Colors.white;
  String captchaText = S.current.getCodeVerification;
  bool changeFlag = false; // 是否正在变动中
  bool isObscure = false; // 是否为密码
  Timer? _timer; // 定时对象
  final FocusNode _focusNode = FocusNode(); // 光标
  bool isFocus = false; // 是否聚集

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode.addListener(() {
      setState(() {
        isFocus = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    if (_timer != null) _timer!.cancel();
    if (widget.controller == null) {
      _controller?.dispose();
    }
    super.dispose();
  }

  // 动态验证
  List<TextInputFormatter> dyFormatters() {
    List<TextInputFormatter> formmatterList = [];
    switch (widget.inputType) {
      case INPUT_TYPE.captcha:
        formmatterList.addAll([
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ]);
        break;
      case INPUT_TYPE.password:
        isObscure = true;
        break;
      default:
        formmatterList.addAll([
          FilteringTextInputFormatter.singleLineFormatter,
          // LengthLimitingTextInputFormatter(11), // 限制长度
        ]);
    }
    return formmatterList;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 50.w),
      margin: widget.margin,
      decoration: BoxDecoration(
        // color: Color(0xFFF5F7F9),
        borderRadius: BorderRadius.circular(48),
      ),
      child: Stack(
        children: [
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            style: TextStyle(color: widget.textColor),
            obscureText: isObscure,
            autofocus: widget.autofocus ?? false,
            keyboardType: widget.keyboardType ?? TextInputType.text,
            // 默认键盘类型
            inputFormatters: widget.inputFormatters ?? dyFormatters(),
            decoration: InputDecoration(
              isCollapsed: true,
              hintText: widget.hintText ?? '',
              hintStyle: TextStyle(
                fontSize: baseTextSize,
                color: widget.hintColor,
              ),
              // 底部边框线
              border: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: widget.underLineColor ?? AppColors.color000),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: widget.underLineColor ?? AppColors.color000),
              ),
              focusedErrorBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: widget.underLineColor ?? AppColors.color000),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: widget.underLineColor ?? AppColors.color000),
              ),
            ),
            onChanged: (value) {
              if (widget.onChanged != null) {
                widget.onChanged!(value);
              }
            },
          ),
          // 右侧扩展区
          rightFixedWidget(),
        ],
      ),
    );
  }

  // 右侧固定组件
  Widget rightFixedWidget() {
    Widget fixedChild = const Positioned(
        right: 0,
        child: SizedBox(
          width: 0,
          height: 0,
        ));
    switch (widget.inputType) {
      case INPUT_TYPE.captcha:
        fixedChild = Positioned(
          right: 0,
          top: 14,
          child: GestureDetector(
            onTap: onTapCaptcha,
            child: Text(
              captchaText,
              style: TextStyle(
                // 是否灰色
                color: changeFlag
                    ? const Color(0xFFC4C7CD)
                    : (widget.captchaColor ?? Colors.blue),
                fontSize: baseTextSize,
              ),
            ),
          ),
        );
        break;
      // 关闭icon组件，聚集时显示
      case INPUT_TYPE.close:
        if (isFocus) {
          fixedChild = Positioned(
            right: 0,
            top: 15,
            child: GestureDetector(
              onTap: () {
                _controller!.clear();
              },
              child: Icon(Icons.close, size: 36.sp),
            ),
          );
        }
        break;
      default:
    }
    return fixedChild;
  }

  // 验证码事件
  void onTapCaptcha() async {
    if (changeFlag) return;
    int seconds = 59;
    if (widget.onTapCaptcha != null) {
      bool flag = await widget.onTapCaptcha!(seconds);
      // 外层控制是否执行
      if (!flag) return;
    }
    setState(() {
      changeFlag = true;
      captchaText = '${S.current.Resend} ${seconds}s';
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      seconds--;
      setState(() {
        captchaText = '${S.current.Resend} ${seconds}s';
      });
      // 结束
      if (seconds <= 0) {
        timer.cancel();
        _timer = null;
        setState(() {
          changeFlag = false;
          captchaText = S.current.getCodeVerification;
        });
      }
    });
  }
}
