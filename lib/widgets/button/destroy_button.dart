import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/button/button_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// 危险类型的按钮， 如删除等
class DestroyButton extends StatelessWidget {
  const DestroyButton({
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
          color: const Color(0xFFF43040),
        ),
        child: ButtonText(
          text,
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.gap15,
          vertical: Dimens.gap8,
        ),
      ),
      onPressed: onPressed,
    );
  }
}
