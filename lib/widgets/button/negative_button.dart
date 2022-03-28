import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/button/button_text.dart';
import 'package:flutter/cupertino.dart';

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
          color: const Color(0xFF64696E),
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
