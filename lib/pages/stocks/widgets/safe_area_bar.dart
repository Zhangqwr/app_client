import 'package:flutter/material.dart';

class SafeAreaBar extends StatelessWidget {
  /// 内容组件
  final List<Widget> children;

  /// 背景色
  final Color? color;

  const SafeAreaBar({Key? key, required this.children, this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final query = MediaQuery.of(context);
    return Container(
      color: color,
      child: Column(
        children: [
          if (query.padding.top > 0) SizedBox(height: query.padding.top),
          ...children,
          if (query.padding.bottom > 0) SizedBox(height: query.padding.bottom),
        ],
      ),
    );
  }
}
