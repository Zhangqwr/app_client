import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

import 'accessory_cover_data_mock.dart';

class SteamStockMock implements SteamStockData, ModifyPriceStockDate {
  @override
  double get abrasion => 0.33;

  @override
  AccessoryCoverData get coverData => AccessoryCoverDataMock();

  @override
  String get name => 'AK那个47AK那个47AK那个47AK那个47AK那个47AK那个47';

  @override
  double? offer;

  @override
  double get price => 3.33;

  @override
  String? comment;

  @override
  int get appId => throw UnimplementedError();

  @override
  int get assetId => throw UnimplementedError();

  @override
  bool get selling => true;

  @override
  List<SteamInventorySticker> get stickers => [];

  @override
  int get id => 100;

  @override
  String? get cd => null;

  @override
  DateTime? get lockEndDate => null;
}
