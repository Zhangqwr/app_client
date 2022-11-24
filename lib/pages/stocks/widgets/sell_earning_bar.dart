import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:flutter/cupertino.dart';

/// 上架页预收益展示
class SellEarningBar extends StatelessWidget {
  const SellEarningBar({
    Key? key,
    this.number,
    this.amount,
  }) : super(key: key);
  final int? number;
  final double? amount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 30,
      child: Container(
        color: AppColors.tipsBackgroundColor,
        child: Center(
          child: RichTextBuilder.build(
            buildText(),
            color: AppColors.colorFFF,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  String buildText() {
    return S.current.sellEarningsTips(buildNumberText(), buildAmountText());
  }

  String buildNumberText() {
    if (number == null) {
      return "{-}";
    }
    return "{${number}}";
  }

  String buildAmountText() {
    if (amount == null) {
      return "{-}";
    }
    return "{${amount!.toStringAsCeilFixed(2).insertSymbolAtStart()}}";
  }
}
