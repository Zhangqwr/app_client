import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:openapi/openapi.dart';

class SellingInventoryCover implements AccessoryCoverData {
  final Market base;

  SellingInventoryCover(this.base);
  @override
  String? get abrasionColor => '0xFF34C759';

  @override
  String? get abrasionText => base.quality ?? '';

  @override
  String get cover =>
      "https://steamcommunity-a.akamaihd.net/economy/image/" +
      (base.iconUrlLarge ?? base.iconUrl ?? '');

  @override
  String? get qualityColor => '#34C759';

  @override
  String? get qualityStr => base.quality ?? '';
}

class SellingInventory implements SteamStockData, ModifyPriceStockDate {
  SellingInventory(this.base) : offer = base.firstPrice?.toDouble();
  final Market base;

  @override
  String? comment;

  @override
  double? offer;

  @override
  double get abrasion => base.exteriorValue?.toDouble() ?? 0;

  @override
  int get appid => base.appId ?? 0;

  @override
  String get assetid => base.assetId?.toString() ?? '0';

  @override
  AccessoryCoverData get coverData => SellingInventoryCover(base);

  @override
  String get name => base.name ?? '';

  @override
  double get price => base.price?.toDouble() ?? 0;

  @override

  /// 我的库存就是在售卖中的
  bool get selling => true;
}
