import 'package:flutter/material.dart';

// This class (or a class that this class inherits from) is marked as '@immutable', but one or more of its instance fields aren't final: LightText._defTextStyle, LightText._defLightStyle
class LightText extends StatelessWidget {
  final String text; // 要显示的内容
  final String lightText; // 要显示的内容中，需要高亮显示的文字(默认为空字符串，即不高亮显示文本)
  final TextStyle? textStyle; // 要显示的内容的文本风格
  final TextStyle? lightStyle; // 要显示的内容中，需要高亮显示的文字的文本风格
  final TextOverflow overflow; // 越界效果, 默认不换行，显示省略号

  // 默认普通文本的样式
  final TextStyle _defTextStyle = TextStyle(fontSize: 16, color: Colors.black);

  // 默认高亮文本的样式
  final TextStyle _defLightStyle = TextStyle(fontSize: 16, color: Colors.blue);

  LightText(
      {Key? key,
      required this.text,
      this.lightText = "",
      this.textStyle,
      this.lightStyle,
      this.overflow = TextOverflow.ellipsis})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 如果没有需要高亮显示的内容
    if (lightText.isEmpty) {
      return Text(text, style: textStyle ?? _defTextStyle);
    }
    // 如果有需要高亮显示的内容
    return _lightView();
  }

  /// 需要高亮显示的内容
  Widget _lightView() {
    List<TextSpan> spans = [];
    // int start = 0; // 当前要截取字符串的起始位置
    // int end; // end 表示要高亮显示的文本出现在当前字符串中的索引
    final lightTextSet = {...lightText.split('')}.map((e) => e.toLowerCase());
    final lowerText = text.toLowerCase();

    if (text.length == lowerText.length) {
      final lowerTextList = lowerText.split('');
      for (int i = 0; i < lowerTextList.length; i++) {
        final element = lowerTextList[i];
        final realStr = text.substring(i, i + element.length);
        if (lightTextSet.contains(element)) {
          spans.add(
              TextSpan(text: realStr, style: lightStyle ?? _defLightStyle));
        } else {
          spans.add(TextSpan(text: realStr, style: textStyle ?? _defTextStyle));
        }
      }
    } else {
      spans.add(
        TextSpan(text: text, style: textStyle ?? _defTextStyle),
      );
    }

    return RichText(
      text: TextSpan(children: spans),
      overflow: overflow,
    );
  }
}
