import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:flutter/material.dart';

// 饰品图片带一个品质角标
class AccessorySimpleCover extends StatelessWidget {
  final BorderRadius? borderRadius;
  final String url;

  /// 品质文字
  final String? rarityColor;
  final double? aspectRatio;

  const AccessorySimpleCover(
      {Key? key,
      this.borderRadius,
      required this.url,
      this.rarityColor,
      this.aspectRatio})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AccessoryImage(
          url: url,
          borderRadius: borderRadius,
        ),
        if (rarityColor != null)
          Positioned(
            child: IconFont(
              IconNames.icon_quality,
              color: rarityColor,
              size: 13,
            ),
            top: 1,
            right: 1,
          ),
      ],
    );
  }
}
