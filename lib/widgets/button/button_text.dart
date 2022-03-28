import 'package:flutter/material.dart';

class ButtonText extends StatelessWidget {
  const ButtonText(
    this.data, {
    Key? key,
    this.color = Colors.white,
  }) : super(key: key);

  /// 文字
  final String data;

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: const TextStyle(
        fontSize: 13,
        color: Colors.white,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
