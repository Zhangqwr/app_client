import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';

/// 通用的筛选器入口
class EntranceCommonFilter extends StatelessWidget {
  final GestureTapCallback? onTap;
  final double? leftSize;
  final double? rightSize;

  const EntranceCommonFilter(
      {Key? key, required this.onTap, this.leftSize, this.rightSize})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return CustomGestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            width: leftSize ?? 0,
          ),
          IconFont(
            IconNames.icon_filtrate_app,
            size: 11,
            color: '#333333',
          ),
          Text(
            ' ${S.of(context).screenBtn}',
            style: TextStyle(color: AppColors.color333, fontSize: 14),
          ),
          SizedBox(
            width: rightSize ?? 0,
          ),
        ],
      ),
    );
  }
}
