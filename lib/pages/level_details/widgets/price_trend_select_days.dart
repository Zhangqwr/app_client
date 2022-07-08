import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend_line_chart.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';

/// 价格走势选择时间组件
class PriceTrendSelectDays extends StatefulWidget {
  const PriceTrendSelectDays({
    Key? key,
    required this.selectDays,
    required this.changeBack,
  }) : super(key: key);
  final PriceTrendDaysType selectDays;
  final void Function(PriceTrendDaysType selectDays) changeBack;

  @override
  _PriceTrendSelectDaysState createState() => _PriceTrendSelectDaysState();
}

class _PriceTrendSelectDaysState extends State<PriceTrendSelectDays> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: CustomGestureDetector(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconFont(
              IconNames.icon_screen,
              size: 12,
              color: '#666666',
            ),
            const SizedBox(
              width: 16,
            ),
          ],
        ),
        onTap: () {
          showPopover(
            context: context,
            barrierDismissible: true,
            transitionDuration: const Duration(milliseconds: 150),
            bodyBuilder: (context) => ListItems(),
            direction: PopoverDirection.bottom,
            arrowHeight: 15.customFit,
            arrowWidth: 20.customFit,
            radius: 6.customFit,
          );
        },
      ),
    );
  }

  Widget ListItems() {
    final normalTextStyle = TextStyle(color: AppColors.color000);
    final selectedTextStyle = TextStyle(color: AppColors.primaryYellow);
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextButton(
                child: Text(
                  S.current.recentlySevenDays,
                  style: widget.selectDays == PriceTrendDaysType.sevenDay
                      ? selectedTextStyle
                      : normalTextStyle,
                ),
                onPressed: () {
                  widget.changeBack(PriceTrendDaysType.sevenDay);
                  // 关闭弹框
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                child: Text(
                  S.current.recentlyThirtyDays,
                  style: widget.selectDays == PriceTrendDaysType.thirtyDay
                      ? selectedTextStyle
                      : normalTextStyle,
                ),
                onPressed: () {
                  widget.changeBack(PriceTrendDaysType.thirtyDay);
                  // 关闭弹框
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                child: Text(
                  S.current.recentlySixtyDays,
                  style: widget.selectDays == PriceTrendDaysType.sixtyDay
                      ? selectedTextStyle
                      : normalTextStyle,
                ),
                onPressed: () {
                  widget.changeBack(PriceTrendDaysType.sixtyDay);
                  // 关闭弹框
                  Navigator.of(context).pop();
                },
              ),
            ]));
  }
}
