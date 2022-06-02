import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/cupertino.dart';

/// 文字提示须知视图
class Notion extends StatelessWidget {
  const Notion(
    this.text, {
    Key? key,
    this.color = AppColors.color999,
  }) : super(key: key);

  final String text;

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.left,
      style: TextStyle(
        color: color,
        fontSize: 22.customFit,
      ),
    );
  }
}
