import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 库存封面数据
class SteamInventoryForCover implements AccessoryCoverData {
  final SteamInventory base;

  SteamInventoryForCover(this.base);

  @override
  String? get rarityColorStr => base.rarityColor;

  @override
  String? get abrasionText => base.exterior;

  /// 磨损颜色
  @override
  Color? get abrasionColor =>
      showAbrasionColor(base.marketHashName, base.weapon);

  @override
  String get cover => SteamUtils.buildImage(withToken: base.imgUrl ?? '');

  @override
  String? get qualityStr => base.quality;

  /// 类别颜色
  @override
  String? get qualityColor => base.qualityColor;
}

/// 库存包装器，包装基本数据和其他接口的额外数据
/// 可上架：status = 0 & tradable = 1 & marketable  = 1
///
/// 上架中：status = 1
///
/// 无法交易：tradable = 0
///
/// 冷却中：lock_end_date > 当前时间
class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  @override
  bool get unavailable => base.tradable == 0;

  @override
  String get name => base.marketName ?? base.name ?? '';

  @override
  double get abrasion => base.exteriorValue?.toDouble() ?? 0;

  @override
  AccessoryCoverData get coverData => SteamInventoryForCover(base);

  @override
  double get price =>
      (base.estimatePrice ?? base.referencePrice ?? 0).toDouble();

  @override
  double? offer;

  @override
  String? comment;

  @override
  int get appId => base.appId ?? 0;

  @override
  int get assetId => base.assetId ?? 0;

  @override
  String get appAsset => base.appAsset ?? "";

  @override
  bool get selling => base.status == 1 || base.status == 4;

  @override
  List<SteamInventorySticker> get stickers =>
      base.stickerJson != null ? base.stickerJson!.toList(growable: false) : [];

  /// 未上架的steam库存没有市场id
  @override
  int? get marketId => null;

  @override
  DateTime? get lockEndDate => base.lockEndDate;
}
