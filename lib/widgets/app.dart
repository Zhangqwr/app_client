import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:flutter/material.dart';

/// 透明背景 AppBar
Widget transparentAppBar({
  required BuildContext context,
  Widget? title,
  Widget? leading,
  List<Widget>? actions,
}) {
  return AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    title: title != null
        ? Center(
            child: title,
          )
        : null,
    leading: leading,
    actions: actions,
  );
}

/// 10像素 Divider
Widget divider10Px({Color bgColor = AppColors.secondaryElement}) {
  return Container(
    height: duSetWidth(10),
    decoration: BoxDecoration(
      color: bgColor,
    ),
  );
}
