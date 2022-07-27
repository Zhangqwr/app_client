import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';

/// 页面底部的单一按钮
class SafeAreaBottomSingleButton extends StatelessWidget {
  const SafeAreaBottomSingleButton({
    Key? key,
    required this.title,
    this.onPressed,
    this.backgroundColor = AppColors.colorFFF,
    this.buttonBackgroundColor,
  }) : super(key: key);

  final String title;
  final VoidCallback? onPressed;

  /// 背景色
  final Color backgroundColor;

  final Color? buttonBackgroundColor;

  const SafeAreaBottomSingleButton.warn({
    Key? key,
    required this.title,
    this.onPressed,
    this.backgroundColor = AppColors.colorFFF,
    this.buttonBackgroundColor = AppColors.alarmRed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    return SafeAreaBar(
      color: backgroundColor,
      children: [
        const Divider(
          height: 1,
        ),
        Container(
          padding: EdgeInsets.only(
            left: Dimens.screenPadding,
            right: Dimens.screenPadding,
            top: Dimens.gap10,
            bottom: padding.bottom > 0 ? 0 : Dimens.gap10,
          ),
          child: BtnCustomWidget(
            title: title,
            minWidth: 0,
            height: 37,
            titleSize: 15,
            radius: 2,
            titleColor: AppColors.colorFFF,
            backgroundColor: buttonBackgroundColor,
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
