import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:flutter/material.dart';

class BuyerJoinSteamTime extends StatelessWidget {
  static double height = 36;
  const BuyerJoinSteamTime(
      {Key? key, required this.time, required this.isBuyer})
      : super(key: key);
  final bool isBuyer;
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        height: BuyerJoinSteamTime.height,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconFont(IconNames.icon_warning),
            Text(
              isBuyer
                  ? S.of(context).sellerJoinSteam
                  : S.of(context).buyerJoinSteam,
              style: const TextStyle(color: Color(0xFF333333), fontSize: 12),
            ),
            Text(
              time.formattedByYYYYMMDD + S.of(context).lackBuyerAndSellerTime,
              style:
                  const TextStyle(color: AppColors.primaryYellow, fontSize: 12),
            ),
            IconFont(IconNames.icon_warning),
          ],
        ),
      ),
    );
  }
}
