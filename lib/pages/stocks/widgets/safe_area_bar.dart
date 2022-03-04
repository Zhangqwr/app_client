import 'package:flutter/cupertino.dart';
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
      child: Column(
        children: []
          ..add(SizedBox(height: query.padding.top))
          ..addAll(children)
          ..add(SizedBox(height: query.padding.bottom)),
      ),
    );
  }
}
