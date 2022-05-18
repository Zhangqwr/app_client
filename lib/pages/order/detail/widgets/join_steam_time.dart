import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:flutter/material.dart';

class JoinSteamTime extends StatelessWidget {
  static double height = 36;
  const JoinSteamTime({Key? key, this.time, required this.isBuyer})
      : super(key: key);
  final bool isBuyer;
  final DateTime? time;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gaps.vGap10,
        Container(
          height: JoinSteamTime.height,
          padding: const EdgeInsets.symmetric(vertical: 10),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconFont(
                IconNames.icon_warning,
                color: '#F43040',
              ),
              Text(
                isBuyer
                    ? S.of(context).sellerJoinSteam
                    : S.of(context).buyerJoinSteam,
                style:
                    const TextStyle(color: AppColors.darkerText, fontSize: 12),
              ),
              Text(
                time != null ? time!.formattedByYYYYMMDD : "未知",
                style: const TextStyle(color: AppColors.alarmRed, fontSize: 12),
              ),
              IconFont(
                IconNames.icon_warning,
                color: '#F43040',
              ),
            ],
          ),
        ),
        Gaps.vGap10,
      ],
    );
  }
}
