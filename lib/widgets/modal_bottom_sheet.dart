import 'package:flutter/material.dart';

typedef ModalBottomSheetChildBuilder = Widget Function(BuildContext context);

class ModalBottomSheet<T> {
  /// 是否允许下拉关闭
  final bool isScrollControlled;

  /// 高度占比。0~1
  final double? heightFactor;

  /// 固定高度。优先级高于[heightFactor]
  final double? height;

  /// 子控件构造
  final ModalBottomSheetChildBuilder builder;

  ModalBottomSheet(
      {this.isScrollControlled = true,
      this.heightFactor,
      this.height,
      required this.builder});

  /// 显示
  Future<T?> present(BuildContext rootContext) {
    return showModalBottomSheet(
      context: rootContext,
      backgroundColor: Colors.white,
      isScrollControlled: isScrollControlled,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.0),
          topRight: Radius.circular(10.0),
        ),
      ),
      builder: (BuildContext context) {
        if (height != null) {
          return SizedBox(
            height: height,
            child: builder(context),
          );
        }
        return FractionallySizedBox(
          heightFactor: heightFactor,
          child: builder(
            context,
          ),
        );
      },
    );
  }

  /// 关闭
  static void dismiss<T>(BuildContext context, [T? result]) {
    return Navigator.pop<T>(context, result);
  }
}
