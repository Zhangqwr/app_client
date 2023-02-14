import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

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

  /// 改名信息
  String? get nameFlag;

  /// 游戏id
  int? get appId;
}

/// 标记种类
enum AccessoryCoverMarker {
  qualityStr, // 类别文字
  rarity, // 品质颜色
  abrasion, // 磨损度文字
  nameFlag, // 改名信息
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

  /// 底部内容安全部高度（库存列表内可能会有一个磨损度组件叠加在饰品图片上层，需要留出来安全区）
  final double? bottomSafeArea;

  final String? view2dPositive;

  const AccessoryCover({
    Key? key,
    required this.data,
    this.view2dPositive,
    this.enabledMarkers = AccessoryCoverMarker.values,
    this.borderRadius,
    this.aspectRatio = AccessoryImageDimens.ratio_w340,
    this.bottomSafeArea = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    // 添加饰品图片
    children.add(AccessoryImage(
      url: data.cover,
      view2dPositive: view2dPositive,
      borderRadius: borderRadius,
      appId: data.appId,
    ));

    /// 右上角质量标志
    addRarityMsg(children);

    // 添加物品磨损度、纪念品等属性
    addLeftTopMsg(children);

    // 添加左下角改名标识
    addLeftBottomMsg(children);

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Stack(
          children: children,
        ),
      ),
    );
  }

  /// 添加右上角的质量标志
  void addRarityMsg(List<Widget> children) {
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
  }

  /// 添加物品磨损度、纪念品等属性
  void addLeftTopMsg(List<Widget> children) {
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
                                horizontal: 6.customFit, vertical: 5.customFit),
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
  }

  /// 添加左下角改名标识
  void addLeftBottomMsg(List<Widget> children) {
    if (enabledMarkers.contains(AccessoryCoverMarker.nameFlag)) {
      if (data.nameFlag != null && data.nameFlag!.isNotEmpty) {
        children.add(
          Positioned(
            child: Container(
              padding: EdgeInsets.all(3),
              child: IconFont(
                IconNames.icon_gaiming_01,
                size: 13,
              ),
            ),
            left: 0,
            bottom: bottomSafeArea ?? 0,
          ),
        );
      }
    }
  }

  // 获取要展示的类别文字
  String? showQualityStr() {
    if (enabledMarkers.contains(AccessoryCoverMarker.qualityStr) &&
        data.qualityStr != null) {
      return data.qualityStr;
    }
    return null;
  }
}
