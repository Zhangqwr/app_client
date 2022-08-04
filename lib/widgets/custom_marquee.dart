import 'dart:async';

import 'package:flutter/material.dart';

/// 自定义跑马灯类型公告组件
class CustomMarqueeWidget extends StatefulWidget {
  /// 显示的文案
  final String showText;

  /// 文字颜色：默认白色
  final Color? color;

  /// 文字大小：默认11
  final double? fontSize;

  /// 背景颜色：默认黑色
  final Color? backgroundColor;

  /// 从左侧开始滚动（如果可以滚动时，默认从右侧开始）
  final bool? scrollByLeft;

  const CustomMarqueeWidget(
      {Key? key,
      required this.showText,
      this.backgroundColor = const Color(0xFF14191E),
      this.scrollByLeft,
      this.color,
      this.fontSize})
      : super(key: key);

  @override
  _CustomMarqueeWidgetState createState() => _CustomMarqueeWidgetState();
}

class _CustomMarqueeWidgetState extends State<CustomMarqueeWidget> {
  final ScrollController scrollController = ScrollController();
  Timer? timer;
  final double _moveDistance = 3.0;
  final int _timerRest = 100;
  double position = 0.0;
  final GlobalKey _key = GlobalKey();
  late TextStyle textStyle = TextStyle(
      color: widget.color ?? Colors.white, fontSize: widget.fontSize ?? 11);

  // 已经加载过回调
  bool hadFrameCallback = false;

  // 是否应该自动滚动（内容宽度比组件宽的时候，才需要滚动）
  bool shouldScroll = false;

  // 获取key对应组件宽度
  double get widgetWidth =>
      _key.currentContext?.findRenderObject()?.paintBounds.size.width ?? 0;

  // 计算之后的文本宽度
  late double textWidth = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((callback) {
      hadFrameCallback = true;
      textWidth = calculateTextHeight(widget.showText, textStyle.fontSize,
              textStyle.fontWeight, double.infinity, 1)
          .width;
      shouldScroll = textWidth >= widgetWidth;
      setState(() {
        if (shouldScroll) {
          if (widget.scrollByLeft == true) {
            position = widgetWidth;
            scrollController.jumpTo(position);
          }
          startTimer();
        }
      });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer?.cancel();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(milliseconds: _timerRest), (timer) {
      double maxScrollExtent = scrollController.position.maxScrollExtent;
      double pixels = scrollController.position.pixels;
      if (pixels + _moveDistance >= maxScrollExtent) {
        position = 0;
        scrollController.jumpTo(position);
      }
      position += _moveDistance;
      // position = 100;
      scrollController.animateTo(position,
          duration: Duration(milliseconds: _timerRest), curve: Curves.linear);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.backgroundColor,
      height: 30,
      child: ListView(
        key: _key,
        scrollDirection: Axis.horizontal,
        controller: scrollController,
        physics: const NeverScrollableScrollPhysics(),
        children: hadFrameCallback == true
            ? [getSpace(true), getTextContent(), getSpace(false)]
            : [],
      ),
    );
  }

  /// 获取间距组件
  /// left 是否是左侧间距
  Widget getSpace(bool left) {
    double width = widgetWidth;
    if (shouldScroll == false) {
      // 不滚动时，如果设置的从左侧开始，那么内容左对齐
      if (widget.scrollByLeft == true && left == true) {
        width = 0;
      } else {
        width = (width - textWidth) * 0.5;
      }
    }
    return Container(
      width: width,
    );
  }

  Widget getTextContent() {
    return Center(
        child: Text(
      widget.showText,
      style: textStyle,
    ));
  }

  /// 计算文本显示大小
  ///value: 文本内容；fontSize : 文字的大小；fontWeight：文字权重；maxWidth：文本框的最大宽度；maxLines：文本支持最大多少行 ；locale：当前手机语言；textScaleFactor：手机系统可以设置字体大小（默认1.0）
  Size calculateTextHeight(String value, double? fontSize,
      FontWeight? fontWeight, double maxWidth, int maxLines) {
// value = filterText(value);
    TextPainter painter = TextPainter(

        ///AUTO：华为手机如果不指定locale的时候，该方法算出来的文字高度是比系统计算偏小的。
        locale: WidgetsBinding.instance.window.locale,
        maxLines: maxLines,
        textDirection: TextDirection.ltr,
// textScaleFactor: textScaleFactor //字体缩放大小
        text: TextSpan(
            text: value,
            style: TextStyle(
              fontWeight: fontWeight,
              fontSize: fontSize,
            )));
    painter.layout(maxWidth: maxWidth);

    return Size(painter.width, painter.height);
  }
}
