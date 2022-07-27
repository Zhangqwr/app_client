import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/button/button_text.dart';
import 'package:cs2go_app/widgets/container/primary_gradient_decoration.dart';
import 'package:flutter/cupertino.dart';

/// 自定义的基础按钮
class AppButton extends StatelessWidget {
  static const EdgeInsets _insets = EdgeInsets.symmetric(
    horizontal: Dimens.screenPadding,
    vertical: Dimens.gap6,
  );

  /// 默认的水平填充。在使用指定高度时可以考虑使用
  static const EdgeInsets defaultHorizontal = EdgeInsets.symmetric(
    horizontal: Dimens.screenPadding,
  );

  const AppButton({
    Key? key,
    required this.onPressed,
    this.text,
    this.textStyle,
    this.decoration,
    this.child,
    this.height,
    this.padding = _insets,
    this.enabled = true,
    this.alignment,
  }) : super(key: key);

  /// 需要显示的文字。
  final String? text;

  /// 文字的样式
  final TextStyle? textStyle;

  /// 自定义的widget。若不为空，则替换[text]
  final Widget? child;

  /// 指定高度
  final double? height;

  /// 对齐方式
  final AlignmentGeometry? alignment;

  /// 四周填充，默认水平15，垂直6
  final EdgeInsets? padding;

  /// 装饰
  final Decoration? decoration;

  /// 点击动作
  final VoidCallback onPressed;

  /// 是否可用。不可用时会变半透明状态。默认true
  final bool enabled;

  /// 确定类型的按钮
  const AppButton.positive({
    Key? key,
    this.text,
    this.textStyle,
    this.child,
    this.height,
    this.padding = _insets,
    required this.onPressed,
    this.enabled = true,
    this.alignment,
  })  : decoration = const PrimaryGradientDecoration(),
        super(key: key);

  /// 选中类型的按钮
  const AppButton.selected({
    Key? key,
    this.text,
    this.child,
    this.height,
    this.padding = _insets,
    required this.onPressed,
    this.enabled = true,
    this.alignment,
    this.textStyle = const TextStyle(
      color: AppColors.primaryYellow,
      fontSize: 13,
    ),
  })  : decoration = const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          color: AppColors.primaryYellowBg,
        ),
        super(key: key);

  /// 取消类型的按钮
  const AppButton.negative({
    Key? key,
    this.text,
    this.child,
    this.height,
    this.padding = _insets,
    required this.onPressed,
    this.enabled = true,
    this.alignment,
    this.textStyle = const TextStyle(
      color: AppColors.color666,
      fontSize: 13,
    ),
  })  : decoration = const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          color: AppColors.grayBackground,
        ),
        super(key: key);

  /// 删除类型的按钮
  const AppButton.destroy(
      {Key? key,
      this.text,
      this.child,
      this.height,
      this.padding = _insets,
      required this.onPressed,
      this.enabled = true,
      this.alignment,
      this.textStyle = const TextStyle(
        color: AppColors.colorFFF,
        fontSize: 13,
      )})
      : decoration = const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          color: Color(0xFFF43040),
        ),
        super(key: key);

  /// 删除类型的按钮
  const AppButton.border(
      {Key? key,
      this.text,
      this.child,
      this.height,
      this.padding = _insets,
      required this.onPressed,
      this.enabled = true,
      this.alignment,
      this.textStyle = const TextStyle(
        color: AppColors.primaryAuxiliaryYellow,
        fontSize: 13,
      )})
      : decoration = const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(3)),
          border: Border(
            top: BorderSide(color: AppColors.primaryAuxiliaryYellow),
            right: BorderSide(color: AppColors.primaryAuxiliaryYellow),
            bottom: BorderSide(color: AppColors.primaryAuxiliaryYellow),
            left: BorderSide(color: AppColors.primaryAuxiliaryYellow),
          ),
        ),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget widget = CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      child: Container(
        alignment: alignment,
        decoration: decoration,
        child: child ??
            (text != null ? ButtonText(text!, style: textStyle) : null),
        padding: padding,
        height: height,
      ),
      onPressed: onPressed,
    );
    if (!enabled) {
      widget = AbsorbPointer(
        child: Opacity(
          opacity: 0.5,
          child: widget,
        ),
      );
    }
    return widget;
  }
}
