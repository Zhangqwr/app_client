import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/quality_acronym.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WantAccessoryPickerItemModel
    implements AccessoryCoverData, SteamStockData {
  final SteamItem base;

  WantAccessoryPickerItemModel(this.base);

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
  String? get nameFlag => null;

  @override
  double get abrasion => 0;

  @override
  AccessoryCoverData get coverData => this;

  @override
  DateTime? get lockEndDate => null;

  @override
  String? get name => base.localMarket;

  @override
  double get price => base.localSteamPrice?.toDouble() ?? 0;

  @override
  String get currency => base.currencyLocal ?? "-";

  @override
  bool get selling => false;

  @override
  List<SteamInventorySticker> get stickers => [];

  @override
  bool get unavailable => base.tradable == 0 || base.marketable == 0;

  @override
  String? get assetsId => null;

  @override
  String? get phaseName => null;

  /// 游戏id
  int? get appId => base.appId;
}
