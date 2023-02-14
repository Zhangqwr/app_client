import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/quality_acronym.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class SellingInventoryCover implements AccessoryCoverData {
  final Market base;

  SellingInventoryCover(this.base);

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

  @override
  String? get rarityColorStr => base.rarityColor;

  /// 改名信息
  @override
  String? get nameFlag => base.nameFlag;

  /// 游戏id
  int? get appId => base.appId;
}

class SellingInventory implements SteamStockData, ModifyPriceStockDate {
  SellingInventory(this.base) : offer = base.sellPrice.toDouble();
  final Market base;

  @override
  String? comment;

  @override
  double? offer;

  @override
  double get abrasion => base.exteriorValue?.toDouble() ?? 0;

  @override
  int get appId => base.appId ?? 0;

  @override
  int get assetId => base.assetId ?? 0;

  @override
  String get appAsset => base.appAsset;

  @override
  AccessoryCoverData get coverData => SellingInventoryCover(base);

  @override
  String get name => base.localMarket ?? base.name ?? '';

  @override
  double get price => base.sellPrice.toDouble();

  @override
  double get dqfPrice => base.localReferencePrice.toDouble();

  @override
  double get steamPrice => base.localSteamPrice.toDouble();

  @override
  String get currency => base.currencyLocal ?? "-";

  /// 我的库存就是在售卖中的
  @override
  bool get selling => true;

  @override
  DateTime? get lockEndDate => null;

  @override
  List<SteamInventorySticker> get stickers => base.stickerJson.toList();

  @override
  bool get unavailable => base.tradable == 0 || base.marketable == 0;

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
