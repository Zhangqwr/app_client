import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/widgets.dart';

/// 自定义按钮。
/// 支持 多个子控件；指定排列方向；
class ConvenientButton extends StatelessWidget {
  /// 按钮子控件
  final List<Widget> children;

  /// 排列方向
  final Axis direction;

  /// 点击回调
  final GestureTapCallback? onTap;

  const ConvenientButton(
      {Key? key,
      required this.children,
      this.onTap,
      this.direction = Axis.vertical})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomGestureDetector(
      child: Flex(
        children: children,
        crossAxisAlignment: CrossAxisAlignment.center,
        direction: direction,
      ),
      onTap: onTap,
    );
  }
}
