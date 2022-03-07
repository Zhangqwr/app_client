import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:flutter/material.dart';

import 'accessory_image.dart';

abstract class AccessoryCoverData {
  /// 封面
  String get cover;

  /// 类别文字，颜色需要具体计算得知
  String? get qualityStr;

  /// 磨损文字
  String? get abrasionText;

  /// 品质文字
  String? get rarityStr;

  /// 在售数量
  int? get sellVolume;
}

/// 标记种类
enum AccessoryCoverMarker {
  qualityStr, // 类别文字
  rarity, // 品质颜色
  abrasion, // 磨损度文字
  sellVolume, // 在售数量
}

/// 饰品封面组件
class AccessoryCover extends StatelessWidget {
  /// 需要的基本数据
  final AccessoryCoverData data;

  /// 允许的marker列表
  final List<AccessoryCoverMarker> enabledMarkers;
  final BorderRadius? borderRadius;

  const AccessoryCover({
    Key? key,
    required this.data,
    this.enabledMarkers = AccessoryCoverMarker.values,
    this.borderRadius,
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
    double markerPadding = 6;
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
      final rarityColor = showRarityStrColor(data.rarityStr);
      if (data.rarityStr != null && rarityColor != null) {
        children.add(
          Positioned(
            child: IconFont(
              IconNames.icon_quality,
              color: rarityColor,
              size: 13,
            ),
            top: 1,
            right: 1,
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
        topLeft: Radius.circular(7),
        topRight: Radius.circular(1),
        bottomLeft: Radius.circular(7),
        bottomRight: Radius.circular(7));
    final qualityStr = showQualityStr();
    final qualityStrColor = showCategoryStrColor(qualityStr);
    children.add(Positioned(
      left: markerPadding,
      right: markerPadding,
      top: markerPadding,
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
                        data.abrasionText != null)
                      Flexible(
                        child: ClipRRect(
                          borderRadius: abrasionBorderRadius,
                          child: Container(
                            color: showAbrasionStrColor(data.abrasionText),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                            child: Text(
                              "${data.abrasionText}",
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 8),
                            ),
                          ),
                        ),
                      ),
                    // 右边展示的类别
                    if (qualityStr != null)
                      Flexible(
                          child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        child: Text(
                          qualityStr,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style:
                              TextStyle(color: qualityStrColor, fontSize: 8),
                        ),
                      )),
                  ],
                ),
              ),
            ),
          ),
          // 需要显示在售数量
          if (enabledMarkers
              .contains(AccessoryCoverMarker.sellVolume))
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [IconFont(
              IconNames.icon_quantity,
              color: '#34C759',
              size: 10,
            ), Text(' ${data.sellVolume ?? 0}', style: TextStyle(color: AppColors.fromHex('#34C759'), fontSize: 8, fontWeight: fontWeightMedium),)],
          ),
        ],
      ),
    ));

    return AspectRatio(
      aspectRatio: 16.0 / 9.0,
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
