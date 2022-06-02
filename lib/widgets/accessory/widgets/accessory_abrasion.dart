import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/cupertino.dart';

import 'accessory.dart';

/// 磨损进度组件
class AccessoryAbrasion extends StatelessWidget with AccessoryBuilder {
  /// 内边间距
  final EdgeInsets? padding;

  final Color? backgroundColor;

  /// 是否显示磨损文字描述
  final bool enableText;

  /// 磨损度文字颜色
  final Color textColor;

  /// 磨损进度
  final double textFontSize;

  /// 磨损文字四周的间距。在[enableText]为true时有效
  final EdgeInsets? textPadding;

  /// 磨损进度
  final double value;

  /// 磨损进度箭头颜色
  final String arrowColor;

  const AccessoryAbrasion({
    Key? key,
    required this.value,
    this.enableText = false,
    this.textColor = const Color(0xFF666666),
    this.padding,
    this.textPadding = const EdgeInsets.only(left: 0, right: 4),
    this.backgroundColor,
    this.arrowColor = '#666666',
    this.textFontSize = 9,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> backLayerChildren = [];
    double heightForIndicator = 4;

    /// 磨损描述字符
    if (enableText) {
      backLayerChildren.add(
        Container(
          child: buildAbrasionText(
            text: '${S.current.abrasion}：' + value.toString(),
            textColor: textColor,
            textFontSize: (textFontSize * 2).customFit,
          ),
          padding: textPadding,
        ),
      );
    }
    backLayerChildren.add(
      SizedBox(
        height: heightForIndicator,
      ),
    );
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
