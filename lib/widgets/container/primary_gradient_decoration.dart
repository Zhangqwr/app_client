import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:flutter/cupertino.dart';

/// 渐变装饰
class PrimaryGradientDecoration extends BoxDecoration {
  const PrimaryGradientDecoration()
      : super(
          gradient: primaryGradient,
          borderRadius: const BorderRadius.all(Radius.circular(3)),
        );
}
