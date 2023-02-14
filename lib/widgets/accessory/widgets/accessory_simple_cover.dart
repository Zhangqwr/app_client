import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:flutter/material.dart';

// 饰品图片带一个品质角标
class AccessorySimpleCover extends StatelessWidget {
  final BorderRadius? borderRadius;
  final String url;
  final int? appId;

  /// 品质文字
  final String? rarityColor;
  final double? aspectRatio;

  const AccessorySimpleCover(
      {Key? key,
      this.borderRadius = const BorderRadius.all(Radius.circular(4)),
      required this.url,
      this.rarityColor,
      this.aspectRatio,
      this.appId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget result = Stack(
      children: [
        AccessoryImage(
          url: url,
          appId: appId,
        ),
        if (rarityColor != null)
          Positioned(
            child: IconFont(
              IconNames.icon_quality,
              color: rarityColor,
              size: 13,
            ),
            top: 0,
            right: 0,
          ),
      ],
    );
    if (borderRadius != null) {
      result = ClipRRect(borderRadius: borderRadius, child: result);
    }
    // 设置比例的时候，说明没有设置具体的大小，如果直接只用Stack包裹，会出现大小异常，所以这里用比例组件包裹一下
    if (aspectRatio != null) {
      return AspectRatio(
        aspectRatio: aspectRatio!,
        child: result,
      );
    }
    return result;
  }
}
