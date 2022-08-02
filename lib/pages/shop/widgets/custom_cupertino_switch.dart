import 'package:cs2go_app/constants/dimens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 可以自定义大小的苹果类型开关
class CustomCupertinoSwitch extends StatelessWidget {
  final bool value;

  // 目标宽度
  final double? width;

  // 目标高度
  final double? height;

  // 不可用
  final bool? disable;

  // 点击回调(不设置的时候，会覆盖一层视图，屏蔽点击，自己处理对应的点击事件)
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? trackColor;
  final Color? thumbColor;

  const CustomCupertinoSwitch({
    Key? key,
    required this.value,
    this.width,
    this.height,
    this.disable,
    this.onChanged,
    this.activeColor,
    this.trackColor,
    this.thumbColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double realWidth = Dimens.kSwitchWidth;
    double realHeight = Dimens.kSwitchHeight;
    final widthValid = width != null && width! > 0;
    final heightValid = height != null && height! > 0;
    if (widthValid && heightValid) {
      realWidth = width!;
      realHeight = height!;
    } else if (widthValid) {
      realWidth = width!;
      realHeight = realWidth * Dimens.kSwitchHeight / Dimens.kSwitchWidth;
    } else if (heightValid) {
      realHeight = height!;
      realWidth = realHeight * Dimens.kSwitchWidth / Dimens.kSwitchHeight;
    }
    return Container(
      width: realWidth,
      height: realHeight,
      child: Stack(
        children: [
          Transform.scale(
            scale: realHeight / Dimens.kSwitchHeight,
            child: CupertinoSwitch(
                activeColor: activeColor,
                trackColor: trackColor,
                thumbColor: thumbColor,
                value: value,
                onChanged: disable == true ? null : _onSwitchClick),
          ),
          if (onChanged == null)
            Container(
              // 如果不设置透明颜色，还是可以点击到CupertinoSwitch，造成自定义的事件无法响应
              color: Colors.transparent,
            )
        ],
      ),
    );
  }

  _onSwitchClick(bool value) async {
    if (onChanged != null) {
      onChanged!(value);
    }
  }
}
