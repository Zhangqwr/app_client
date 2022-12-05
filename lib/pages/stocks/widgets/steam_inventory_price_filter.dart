import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SteamInventoryPriceFilter extends StatelessWidget {
  /// 是否为升序模式。默认true
  final bool? up;
  const SteamInventoryPriceFilter({
    Key? key,
    this.up,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          up == null
              ? S.current.filterSortDefault
              : up == true
                  ? S.current.filterSortPriceAscending
                  : S.current.filterSortPriceDescending,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.color666,
          ),
        ),
        Gaps.hGap4,
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.rotate(
              angle: 3.14,
              child: IconFont(
                IconNames.icon_down,
                size: 4,
                color: up == true ? '#FF6B10' : '#666666',
              ),
            ),
            const SizedBox(
              height: 1,
            ),
            IconFont(
              IconNames.icon_down,
              size: 4,
              color: up == false ? '#FF6B10' : '#666666',
            ),
          ],
        )
      ],
    );
  }
}
