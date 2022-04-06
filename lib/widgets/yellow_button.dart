import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class YellowButtonWidget extends StatefulWidget {
  // 按钮文字
  final String text;

  final String textColor;

  // 背景颜色
  final String backgroundColor;

  // 按钮宽度
  final double width;

  // 按钮高度
  final double height;

  // 按钮执行方法
  final VoidCallback? onPressed;

  const YellowButtonWidget({
    Key? key,
    required this.text,
    this.width = 70,
    // 占满全屏写法
    // this.width = double.infinity,
    this.height = 30,
    this.textColor = '#181723',
    required this.onPressed,
    this.backgroundColor = '#FFBB34',
  }) : super(key: key);

  @override
  _YellowButtonWidgetWidgetState createState() =>
      _YellowButtonWidgetWidgetState();
}

class _YellowButtonWidgetWidgetState extends State<YellowButtonWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          AppColors.fromHex('#FF6B10'),
          AppColors.fromHex('#FD9A30')
        ]), // 渐变色
        borderRadius: BorderRadius.circular(2),
      ),
      child: RawMaterialButton(
        disabledElevation: 0,
        padding: const EdgeInsets.all(0),
        highlightElevation: 0,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        constraints: const BoxConstraints(minWidth: 78.0),
        textStyle: const TextStyle(
          color: AppColors.colorFFF
        ),
        onPressed: widget.onPressed,
        child: Text(
          widget.text,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
