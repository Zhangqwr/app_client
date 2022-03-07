import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

/// 库存封面数据
class SteamInventoryForCover implements AccessoryCoverData {
  final SteamInventory base;

  SteamInventoryForCover(this.base);

  @override
  String? get rarityStr => base.rarity;

  @override
  String? get abrasionText => base.exterior;

  @override
  String get cover =>
      SteamUtils.buildImage(withToken: base.iconUrlLarge ?? base.iconUrl ?? '');

  @override
  String? get qualityStr => base.quality;

  @override
  int? get sellVolume => null;
}

/// 库存包装器，包装基本数据和其他接口的额外数据
class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  @override
  String get name => base.name ?? base.marketName ?? '';

  @override
  double get abrasion => ext != null ? (ext!.exteriorValue ?? 0).toDouble() : 0;

  @override
  AccessoryCoverData get coverData => SteamInventoryForCover(base);

  @override
  double get price => (base.referencePrice ?? 0).toDouble();

  @override
  double? offer;

  @override
  String? comment;

  @override
  int get appId => base.appId ?? 0;

  @override
  int get assetId => base.assetId ?? 0;

  @override
  bool get selling => base.status == 1;

  @override
  List<SteamInventorySticker> get stickers =>
      base.stickerJson != null ? base.stickerJson!.toList(growable: false) : [];

  @override
  int get id => base.id;

  @override
  DateTime? get lockEndDate => base.lockEndDate;
}
