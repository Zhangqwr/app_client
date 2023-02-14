import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/quality_acronym.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 对应在售页商品列表数据
class SellingItemModel implements AccessoryCoverData {
  final Market base;

  SellingItemModel(this.base);

  /// 磨损文字
  @override
  String? get abrasionText => base.exteriorShort;

  /// 磨损颜色
  @override
  Color? get abrasionColor =>
      showAbrasionColor(base.marketHashName, base.exteriorColor);

  @override
  String get cover => base.showIconUrl;

  /// 类别文字
  @override
  String? get qualityStr => showQialityAcronym(base.quality);

  /// 类别颜色
  @override
  String? get qualityColor => base.qualityColor;

  @override
  String? get rarityColorStr => base.rarityColor;

  /// 改名信息
  @override
  String? get nameFlag => base.nameFlag;

  /// 2D 正面图
  String? get view2dPositive => base.view2dPositive;

  /// 游戏id
  int? get appId => base.appId;
}
