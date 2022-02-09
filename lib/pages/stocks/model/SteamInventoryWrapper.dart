import 'package:cs2go_app/pages/stocks/model/SteamInventory+Extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:openapi/openapi.dart';

class SteamInventoryForCover implements AccessoryCoverData {
  final SteamInventory base;

  SteamInventoryForCover(this.base);

  @override
  String? get rarityStr => base.rarity;

  @override
  String? get abrasionText => base.exterior;

  @override
  String get cover => base.cover;

  @override
  String? get qualityStr => base.quality;
}

class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  /// 在库存列表使用
  bool selected = false;

  @override
  String get name => base.name;

  @override
  double get abrasion => ext != null ? (ext!.exteriorValue ?? 0).toDouble() : 0;

  @override
  AccessoryCoverData get coverData => SteamInventoryForCover(base);

  @override
  double get price => (base.price ?? 0).toDouble();

  @override
  double? offer;

  @override
  String? comment;

  @override
  // TODO: implement appid
  int get appid => base.appid;

  @override
  // TODO: implement assetid
  String get assetid => base.assetid;

  @override
  bool get selling => base.sellStatus == 1;
}
