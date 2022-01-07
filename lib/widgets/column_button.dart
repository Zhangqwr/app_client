import 'package:flutter/widgets.dart';

/// 多行视图按钮
class ColumnButton extends StatelessWidget {
  final List<Widget> children;
  final GestureTapCallback? onTap;
  const ColumnButton({Key? key, required this.children, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Column(
        children: children,
        crossAxisAlignment: CrossAxisAlignment.center,
      ),
      onTap: onTap,
    );
  }
}
