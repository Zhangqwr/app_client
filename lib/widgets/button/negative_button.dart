import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/button/button_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 确认类型的按钮
class NegativeButton extends StatelessWidget {
  const NegativeButton({
    Key? key,
    required this.text,
    required this.onPressed,
  }) : super(key: key);

  final String text;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: const Color(0xFFF1F2F2),
        ),
        child: ButtonText(
          text,
          color: AppColors.color666,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.gap15,
          vertical: Dimens.gap6,
        ),
      ),
      onPressed: onPressed,
    );
  }
}
