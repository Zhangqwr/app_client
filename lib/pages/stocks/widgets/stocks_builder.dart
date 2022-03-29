import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

mixin StocksBuilder {
  /// 创建高亮状态的文字样式
  TextStyle buildHighlightTextStyle() {
    return const TextStyle(fontSize: 13, color: AppColors.primaryYellow);
  }
}
