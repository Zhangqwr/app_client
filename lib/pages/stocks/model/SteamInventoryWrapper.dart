import 'package:cs2go_app/pages/stocks/model/SteamInventory+Extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:openapi/openapi.dart';

class SteamInventoryForCover implements AccessoryCoverData {
  final SteamInventory base;

  SteamInventoryForCover(this.base);

  @override
  String? get abrasionColor => '0xFF34C759';

  @override
  String? get abrasionText => '建议丢弃';

  @override
  String get cover =>
      'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png';

  @override
  bool? get isKeepsake => true;

  @override
  bool? get isStatTrak => false;

  @override
  String? get qualityColor => '#34C759';
}

class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  /// 在库存列表使用
  bool selected = false;

  @override
  String get cover => base.cover;

  @override
  String get name => base.name;

  @override
  double get abrasion => 0.33;

  @override
  AccessoryCoverData get coverData => SteamInventoryForCover(base);

  @override
  // TODO: implement price
  double get price => (base.price ?? 0).toDouble();
}
