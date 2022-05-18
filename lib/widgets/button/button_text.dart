import 'package:flutter/material.dart';

/// 按钮中的文字
class ButtonText extends StatelessWidget {
  const ButtonText(
    this.data, {
    Key? key,
    this.color = Colors.white,
    this.style,
  }) : super(key: key);

  /// 文字
  final String data;

  final Color color;

  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: style ??
          TextStyle(
            fontSize: 13,
            color: color,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}
