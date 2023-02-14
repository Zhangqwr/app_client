import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/quality_acronym.dart';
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

  /// 磨损文字
  @override
  String? get abrasionText => base.exteriorShort;

  /// 磨损颜色
  @override
  Color? get abrasionColor =>
      showAbrasionColor(base.marketHashName, base.exteriorColor);

  @override
  String get cover => SteamUtils.buildImage(withToken: base.imgUrl ?? '');

  /// 类别文字
  @override
  String? get qualityStr => showQialityAcronym(base.quality);

  /// 类别颜色
  @override
  String? get qualityColor => base.qualityColor;

  /// 改名信息
  @override
  String? get nameFlag => base.nameFlag;

  /// 游戏id
  int? get appId => base.appId;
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

  /// 让每个item显示的固定价格。供应流程，选择库存时，显示该饰品的售出价格
  final num? fixedPrice;

  SteamInventoryWrapper({
    required this.base,
    this.fixedPrice,
  });

  @override
  bool get unavailable => base.tradable == 0 || base.marketable == 0;

  @override
  String get name => base.localMarket ?? base.name ?? '';

  @override
  double get abrasion => base.exteriorValue?.toDouble() ?? 0;

  @override
  AccessoryCoverData get coverData => SteamInventoryForCover(base);

  @override
  double get price =>
      fixedPrice?.toDouble() ?? base.localEstimatePrice?.toDouble() ?? 0;

  @override
  double get dqfPrice =>
      (fixedPrice ?? base.localReferencePrice ?? 0).toDouble();

  @override
  double get steamPrice => (base.localEstimatePrice ?? 0).toDouble();

  @override
  String get currency => base.currencyLocal ?? "-";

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

  @override
  DateTime? get lockEndDate => base.banEndDate ?? base.lockEndDate;

  @override
  String? get assetsId => base.appAsset;

  @override
  String? get phaseName => base.phaseName;

  @override
  String? get phaseColor => base.phaseColor;

  @override
  String? get marketHashName => base.marketHashName;

  @override
  List<ModifyPriceStockDate>? children;

  @override
  String? failReason;
}
