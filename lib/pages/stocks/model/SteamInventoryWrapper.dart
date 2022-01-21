import 'package:cs2go_app/pages/stocks/model/SteamInventory+Extension.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:openapi/openapi.dart';

class SteamInventoryWrapper implements SteamStockData, ModifyPriceStockDate {
  final SteamInventory base;
  SteamInventoryExt? ext;

  SteamInventoryWrapper({required this.base});

  /// 在库存列表使用
  bool selected = false;

  /// SteamStockData

  @override
  String get cover => base.cover;

  @override
  String get name => base.name;

  @override
  double get used => 1.0;
}
