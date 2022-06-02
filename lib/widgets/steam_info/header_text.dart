import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/cupertino.dart';

/// 在header中显示的文字视图
class HeaderText extends StatelessWidget {
  const HeaderText(
    this.text, {
    Key? key,
    this.color = AppColors.color333,
    this.bold = false,
    this.underline = false,
  }) : super(key: key);

  final String text;
  final Color color;
  final bool bold;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: 24.customFit,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        decoration: underline ? TextDecoration.underline : null,
      ),
    );
  }
}
