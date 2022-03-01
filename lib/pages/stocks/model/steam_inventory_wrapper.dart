import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/model/accessory_sticker_data.dart';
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
      SteamUtils.buildImage(withToken: base.iconUrlLarge ?? base.iconUrl!);

  @override
  String? get qualityStr => base.quality;
}

/// 库存贴纸数据
class SteamInventorySticker {
  final Map<String, dynamic> base;

  SteamInventorySticker(this.base);
}

/// 库存包装器，包装基本数据和其他接口的额外数据
class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  @override
  String? get name => base.name;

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
  int? get appId => base.appId;

  @override
  int? get assetId => base.assetId;

  @override
  bool get selling => base.status == 1;

  @override
  List<AccessoryStickerData> get stickers {
    return [];
    // if (base.stickerJson == null) {
    //   return [];
    // }
    // return base.stickerJson!
    //     .where((p0) => p0!.isMap)
    //     .map((e) => AccessoryStickerData.fromJsonObject(e))
    //     .toList();
  }

  @override
  int? get id => base.assetId;

  @override
  String? get cd => base.cdStr;

  @override
  DateTime? get lockEndDate => base.lockEndDate;
}
