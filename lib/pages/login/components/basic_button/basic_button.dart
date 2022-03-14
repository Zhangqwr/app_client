import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BasicButton extends StatelessWidget {
  const BasicButton({
    Key? key,
    this.onPressed,
    required this.title,
    this.titleColor,
    this.color,
    this.highlightColor,
  }) : super(key: key);

  /// 点击事件
  final void Function()? onPressed;

  /// 文本内容
  final String title;

  /// 文本颜色
  final Color? titleColor;

  /// 背景色
  final Color? color;

  /// 移入背景色
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
          padding: MaterialStateProperty.all(
            EdgeInsets.symmetric(vertical: 20.w),
          ),
          backgroundColor: MaterialStateProperty.all(color)),
      onPressed: onPressed,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        child: Text(
          title,
          style: TextStyle(fontSize: 32.sp, color: titleColor),
        ),
      ),
    );
  }
}
