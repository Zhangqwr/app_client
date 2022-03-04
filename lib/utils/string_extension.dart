import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';

extension Convenient on String {
  /// split & map
  List<T> splitMap<T>(Pattern pattern,
      {T Function(String)? onMatch, T Function(String)? onNonMatch}) {
    List<T> ret = [];
    this.splitMapJoin(pattern, onMatch: (m) {
      if (onMatch != null) {
        ret.add(onMatch('${m[0]}'));
      }
      return '';
      // return '${m[0]}';
    }, onNonMatch: (n) {
      if (onNonMatch != null) {
        ret.add(onNonMatch(n));
      }
      return '';
      // return n;
    });
    return ret;
  }

  /// 将字符串转换成带有高亮的富文本组件
  List<InlineSpan> toRichTextChildren() {
    return this
        .splitMap<InlineSpan>(
          RegExp(r'\{.+?\}'),
          onMatch: (m) => TextSpan(
            text: m.replaceAll(RegExp(r'[{}]'), ''),
            style: TextStyle(color: AppColors.primaryYellow, fontSize: 12),
          ),
          onNonMatch: (n) => TextSpan(
            text: n,
            style: TextStyle(color: Color(0xff333333), fontSize: 12),
          ),
        )
        .toList();
  }
}
