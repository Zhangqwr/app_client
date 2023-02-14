import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:flutter/material.dart';

// 饰品图片带改名和2D标识（用于在售列表）
class AccessorySellingListCover extends StatelessWidget {
  final BorderRadius? borderRadius;
  final String url;
  final int? appId;

  /// 改名信息
  final String? nameFlag;

  /// 2D检视图
  final String? view2dPositive;
  final double? aspectRatio;

  const AccessorySellingListCover(
      {Key? key,
      this.borderRadius,
      required this.url,
      this.view2dPositive,
      this.nameFlag,
      this.aspectRatio = AccessoryImageDimens.ratio_w340,
      this.appId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget result = Stack(
      children: [
        AccessoryImage(
          url: url,
          appId: appId,
          view2dPositive: view2dPositive,
        ),
        if (view2dPositive != null)
          Positioned(
            child: Container(
              padding: EdgeInsets.all(3),
              child: IconFont(
                IconNames.icon_see_icon,
                size: 12,
                color: '#ffffff',
              ),
            ),
            right: 0,
            top: 0,
          ),
        if (nameFlag != null && nameFlag!.isNotEmpty)
          Positioned(
            child: Container(
              padding: EdgeInsets.all(3),
              child: IconFont(
                IconNames.icon_gaiming_01,
                size: 13,
              ),
            ),
            left: 0,
            bottom: 0,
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
