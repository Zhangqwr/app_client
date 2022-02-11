import 'package:flutter/material.dart';

class RenderBoxUtil {
  /*根据列表视图中子视图上绑定的Key，计算偏移量*/
  static double offsetY(BuildContext context, GlobalKey globalKey) {
    RenderBox renderObject =
        globalKey.currentContext!.findRenderObject() as RenderBox;
    var offset = renderObject.localToGlobal(Offset.zero);

    return offset.dy;
  }
}
