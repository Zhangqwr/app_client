import 'package:flutter/cupertino.dart';

// 普通组件包装成sliver
SliverToBoxAdapter singleSliverWidget(Widget widget) {
  return SliverToBoxAdapter(
    child: widget,
  );
}
