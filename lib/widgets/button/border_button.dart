import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/button/button_text.dart';
import 'package:flutter/cupertino.dart';

class BorderButton extends StatelessWidget {
  const BorderButton({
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
          border: Border.all(
            color: AppColors.primaryAuxiliaryYellow,
            width: 1,
          ),
        ),
        child: ButtonText(
          text,
          color: AppColors.primaryAuxiliaryYellow,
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
