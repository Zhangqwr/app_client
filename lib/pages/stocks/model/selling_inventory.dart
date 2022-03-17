import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

class SellingInventoryCover implements AccessoryCoverData {
  final Market base;

  SellingInventoryCover(this.base);

  @override
  String? get abrasionText => base.exterior;

  @override
  String get cover =>
      SteamUtils.buildImage(withToken: base.iconUrlLarge ?? base.iconUrl ?? '');

  @override
  String? get qualityStr => base.quality ?? '';

  @override
  String? get rarityStr => base.rarity;
}

class SellingInventory implements SteamStockData, ModifyPriceStockDate {
  SellingInventory(this.base) : offer = base.price?.toDouble() ?? 0;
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
  AccessoryCoverData get coverData => SellingInventoryCover(base);

  @override
  String get name => base.marketName ?? base.name ?? '';

  @override
  double get price => base.price?.toDouble() ?? 0;

  /// 我的库存就是在售卖中的
  @override
  bool get selling => true;

  @override
  int get id => base.id;

  @override
  DateTime? get lockEndDate => null;
  @override
  List<SteamInventorySticker> get stickers => base.stickerJson.toList();

  @override
  bool get unavailable => base.tradable == 0;
}
