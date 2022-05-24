import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'accessory_image.dart';

abstract class AccessoryCoverData {
  /// 封面
  String get cover;

  /// 类别文字，颜色需要具体计算得知
  String? get qualityStr;

  /// 类别文字，颜色需要具体计算得知
  String? get qualityColor;

  /// 磨损文字
  String? get abrasionText;

  /// 磨损颜色
  Color? get abrasionColor;

  /// 品质颜色
  String? get rarityColorStr;
}

/// 标记种类
enum AccessoryCoverMarker {
  qualityStr, // 类别文字
  rarity, // 品质颜色
  abrasion, // 磨损度文字
}

/// 饰品封面组件
class AccessoryCover extends StatelessWidget {
  /// 需要的基本数据
  final AccessoryCoverData data;

  /// 允许的marker列表
  final List<AccessoryCoverMarker> enabledMarkers;

  /// 圆角参数
  final BorderRadius? borderRadius;

  final double aspectRatio;

  const AccessoryCover({
    Key? key,
    required this.data,
    this.enabledMarkers = AccessoryCoverMarker.values,
    this.borderRadius,
    this.aspectRatio = AccessoryImageDimens.ratio340_220,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [
      AccessoryImage(
        url: data.cover,
        borderRadius: borderRadius,
      ),
    ];

    /// icon和边界的距离
    // double markerPadding = 6;
    // double markerSize = 18;

    /// 左上角标志 st或纪念品
    // Widget? topLeftMarker = null;
    // if ((data.isStatTrak ?? false) &&
    //     enabledMarkers.contains(AccessoryCoverMarker.statTrak)) {
    //   topLeftMarker = Image(
    //     image: Assets.images.home.st,
    //     width: markerSize,
    //     height: markerSize,
    //   );
    // } else if ((data.isKeepsake ?? false) &&
    //     enabledMarkers.contains(AccessoryCoverMarker.keepsake)) {
    //   topLeftMarker = Image(
    //     image: Assets.images.home.keepsake,
    //     width: markerSize,
    //     height: markerSize,
    //   );
    // }
    // if (topLeftMarker != null) {
    //   children.add(
    //     Positioned(
    //       child: topLeftMarker,
    //       top: markerPadding,
    //       left: markerPadding,
    //     ),
    //   );
    // }

    /// 右上角质量标志
    if (enabledMarkers.contains(AccessoryCoverMarker.rarity)) {
      final rarityColor = showRarityStrColor(data.rarityColorStr);
      if (data.rarityColorStr != null && rarityColor != null) {
        children.add(
          Positioned(
            child: IconFont(
              IconNames.icon_quality,
              color: rarityColor,
              size: 13,
            ),
            top: 0,
            right: 0,
          ),
        );
      }
    }

    /// 左下角磨损度
    // if (enabledMarkers.contains(AccessoryCoverMarker.abrasion) && data.abrasionText != null) {
    //   children.add(
    //     Positioned(
    //       left: markerPadding,
    //       bottom: markerPadding,
    //       child: Container(
    //         padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
    //         decoration: BoxDecoration(
    //           borderRadius: BorderRadius.all(Radius.circular(20)),
    //           color: AppColors.fromHex(data.abrasionColor ?? ''),
    //         ),
    //         child: Text(
    //           data.abrasionText ?? '',
    //           style: TextStyle(color: Colors.white, fontSize: 8.5),
    //         ),
    //       ),
    //     ),
    //   );
    // }

    // 添加物品磨损度、纪念品等属性
    const abrasionBorderRadius = BorderRadius.only(
        topLeft: Radius.circular(0),
        topRight: Radius.circular(1),
        bottomLeft: Radius.circular(0),
        bottomRight: Radius.circular(7));
    final qualityStr = showQualityStr();
    final qualityStrColor = showCategoryStrColor(data.qualityColor);
    children.add(Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: ClipRRect(
              borderRadius: abrasionBorderRadius,
              child: Container(
                color: AppColors.fromHex("#000000", alpha: 0.5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 左边展示的磨损度
                    if (enabledMarkers
                            .contains(AccessoryCoverMarker.abrasion) &&
                        data.abrasionText != null &&
                        data.abrasionText!.isNotEmpty)
                      Flexible(
                        child: ClipRRect(
                          borderRadius: abrasionBorderRadius,
                          child: Container(
                            color: data.abrasionColor,
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.customFit, vertical: 6.customFit),
                            child: Text(
                              "${data.abrasionText}",
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.customFit),
                            ),
                          ),
                        ),
                      ),
                    // 右边展示的类别
                    if (qualityStr != null && qualityStr.isNotEmpty)
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 2),
                          child: Text(
                            qualityStr,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: qualityStrColor, fontSize: 16.customFit),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ));

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        children: children,
      ),
    );
  }

  // 获取要展示的类别文字
  String? showQualityStr() {
    // 普通不展示
    if (data.qualityStr != null && data.qualityStr != '普通') {
      return data.qualityStr;
    }
    return null;
  }
}
