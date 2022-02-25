import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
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
      SteamUtils.buildImage(withToken: base.iconUrlLarge ?? base.iconUrl);

  @override
  String? get qualityStr => base.quality;
}

/// 库存贴纸数据
class SteamInventorySticker implements AccessoryStickerData {
  final Map<String, dynamic> base;

  SteamInventorySticker(this.base);

  @override
  String get name => base["name"];

  @override
  String get url => base["img"];
}

/// 库存包装器，包装基本数据和其他接口的额外数据
class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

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
  int get appId => base.appid;

  @override
  String get assetId => base.assetid;

  @override
  bool get selling => base.sellStatus == 1;

  @override
  List<AccessoryStickerData> get stickers {
    if (base.sticker == null) {
      return [];
    }
    return base.sticker!.where((p0) => p0!.isMap).map((e) {
      final item = e?.asMap as Map<String, dynamic>;
      return SteamInventorySticker(item);
    }).toList();
  }

  @override
  int get id => int.parse(base.assetid);

  @override
  String? get cd => base.cdStr;
}
