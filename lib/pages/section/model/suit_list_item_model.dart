import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class SuitListItemModel {
  SuitWithItems base;

  SuitListItemModel(this.base);
  /// 封面
  // @override
  // String get cover {
  //   return base.suitItems[0].showIconUrl;
  // }

  /// 磨损文字
  // @override
  // String? get abrasionText => base.exterior;

  /// 磨损颜色
  // @override
  // Color? get abrasionColor =>
  //     showAbrasionColor(base.marketHashName, base.exteriorColor);

  /// 品质文字
  // @override
  // String? get rarityColorStr {
  //   return base.rarityColor;
  // }

  /// 改名信息
  // @override
  // String? get nameFlag => null;

  /// 类别文字
  // @override
  // String? get qualityStr {
  //   return base.quality;
  // }

  /// 类别颜色
  // @override
  // String? get qualityColor => base.qualityColor;
}
