import 'package:flutter/material.dart';

/*
* 用于SliverAppBar自定义bottom时使用
*/
class CustomPreferredSizeWidget extends StatefulWidget
    implements PreferredSizeWidget {
  final Widget child;
  final double height;

  const CustomPreferredSizeWidget(
      {Key? key, required this.child, required this.height})
      : super(key: key);

  @override
  _CustomPreferredSizeWidgetState createState() =>
      _CustomPreferredSizeWidgetState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(height);
}

class _CustomPreferredSizeWidgetState extends State<CustomPreferredSizeWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          // color: Colors.white,
          ),
      child: widget.child,
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
