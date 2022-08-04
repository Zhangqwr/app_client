import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_marquee.dart';
import 'package:flutter/material.dart';

/// 小喇叭通知
class SmallHorn extends StatelessWidget {
  final String text;
  final Color? backGroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry padding;
  final GestureTapCallback? onTap;

  const SmallHorn(
      {Key? key,
      required this.text,
      this.backGroundColor,
      this.textColor,
      this.onTap,
      this.padding = EdgeInsets.zero})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        child: Container(
          color: backGroundColor ?? Colors.white.withOpacity(0.26),
          height: 33,
          child: Row(
            children: [
              Container(
                width: 27,
                height: double.infinity,
                child: Center(
                  child: IconFont(
                    IconNames.icon_tongzhi,
                    color: '#FFFFFF',
                    size: 13,
                  ),
                ),
              ),
              Expanded(
                child: CustomMarqueeWidget(
                  showText: text,
                  fontSize: 13,
                  color: textColor ?? Colors.white,
                  backgroundColor: Colors.transparent,
                  scrollByLeft: true,
                ),
              ),
              CustomGestureDetector(
                onTap: onTap,
                child: Container(
                  width: 27,
                  height: double.infinity,
                  child: Center(
                    child: IconFont(
                      IconNames.icon_guanbi,
                      color: '#FFFFFF',
                      size: 9,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
