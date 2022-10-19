import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'accessory.dart';

/// 磨损进度组件
class AccessoryAbrasion extends StatelessWidget with AccessoryBuilder {
  /// 内边间距
  final EdgeInsets? padding;

  final Color? backgroundColor;

  /// 是否显示磨损文字描述
  final bool enableText;

  /// 是否显示磨损文字描述的标题（磨损：）
  final bool enableTextTitle;

  /// 磨损度文字颜色
  final Color textColor;

  /// 磨损进度文字尺寸
  final double textFontSize;

  /// 磨损文字四周的间距。在[enableText]为true时有效
  final EdgeInsets? textPadding;

  /// 磨损进度
  final double value;

  /// 磨损进度箭头颜色
  final String arrowColor;

  /// 款式内容
  final String? phaseValue;

  /// 款式文字尺寸
  final double phaseFontSize;

  /// 款式颜色(不带#号：ff0000）
  final String? phaseColor;

  const AccessoryAbrasion({
    Key? key,
    required this.value,
    this.enableText = false,
    this.enableTextTitle = true,
    this.textColor = const Color(0xFF666666),
    this.padding,
    this.textPadding = const EdgeInsets.only(left: 0, right: 4),
    this.backgroundColor,
    this.arrowColor = '#666666',
    this.textFontSize = 9,
    this.phaseValue,
    this.phaseFontSize = 9,
    this.phaseColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> backLayerChildren = [];
    double heightForIndicator = 4;
    final showPhaseColor =
        phaseColor ?? AppColors.defaultAccessoryAbrasionPhaseColor;

    /// 磨损描述字符（磨损值）
    if (enableText) {
      String abrasionText = enableTextTitle ? '${S.current.abrasion}：' : '';
      abrasionText += value.toString();
      abrasionText = abrasionText.breakWord();

      backLayerChildren.add(Row(
        children: [
          // 磨损值
          Expanded(
            child: Container(
              child: buildAbrasionText(
                text: abrasionText,
                textColor: textColor,
                textFontSize: (textFontSize * 2).customFit,
              ),
              padding: textPadding,
            ),
          ),
          // 款式
          if (phaseValue != null && phaseValue!.isNotEmpty)
            Container(
              padding: EdgeInsets.symmetric(vertical: 1, horizontal: 3),
              decoration: BoxDecoration(
                border: Border.all(
                    color: AppColors.fromHex(showPhaseColor), width: 1),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                phaseValue ?? '',
                style: TextStyle(
                    fontSize: phaseFontSize,
                    color: AppColors.fromHex(showPhaseColor)),
              ),
            )
        ],
      ));
    }
    backLayerChildren.add(
      SizedBox(
        height: heightForIndicator,
      ),
    );

    /// 磨损度图片指示条
    backLayerChildren.add(
      Container(
        height: 4,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(1)),
          image: DecorationImage(
            image: ExactAssetImage(Assets.images.wearProgressBar.path),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
    return Container(
      color: backgroundColor,
      padding: padding,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: backLayerChildren,
          ),

          /// 磨损度箭头
          /// Positioned用于辅助Align进行定位
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 4,
            child: Align(
              alignment: FractionalOffset(value, 1),
              child: SizedBox(
                width: 1,
                height: 1,
                child: OverflowBox(
                  maxWidth: 100,
                  maxHeight: 100,
                  child: IconFont(
                    IconNames.icon_down,
                    color: arrowColor,
                    size: 4,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
