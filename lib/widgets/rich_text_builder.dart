import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/string_extension.dart';
import 'package:flutter/cupertino.dart';

abstract class RichTextBuilder {
  /// 最近成交{10}件
  static RichText build(
    String string, {
    Color color = AppColors.color333,
    Color highlightColor = AppColors.primaryYellow,
    double fontSize = 14,
    double highlightFontSize = 14,
    bool bold = false,
    bool highlightBold = false,
  }) =>
      RichText(
        text: TextSpan(
          children: string
              .splitMap<InlineSpan>(
                RegExp(r'\{.+?\}'),
                onMatch: (m) => TextSpan(
                  text: m.replaceAll(RegExp(r'[{}]'), ''),
                  style: TextStyle(
                    color: highlightColor,
                    fontSize: highlightFontSize,
                    fontWeight: highlightBold ? FontWeight.bold : null,
                  ),
                ),
                onNonMatch: (n) => TextSpan(
                  text: n,
                  style: TextStyle(
                    color: color,
                    fontSize: fontSize,
                    fontWeight: bold ? FontWeight.bold : null,
                  ),
                ),
              )
              .toList(),
        ),
      );
}
