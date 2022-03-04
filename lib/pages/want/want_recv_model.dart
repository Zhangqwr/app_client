import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

class WantRecvModelCover implements AccessoryCoverData {
  final SteamItem base;

  WantRecvModelCover(this.base);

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

class WantRecvModel implements SteamStockData, ModifyPriceStockDate {
  WantRecvModel(this.base);
  final SteamItem base;

  @override
  String? comment;

  @override
  double? offer;

  @override
  double get abrasion => throw UnimplementedError();

  @override
  int? get appId => base.appId ?? 0;

  @override
  int get assetId => throw UnimplementedError();

  @override
  AccessoryCoverData get coverData => WantRecvModelCover(base);

  @override
  int? get id => base.id;

  @override
  DateTime? get lockEndDate => throw UnimplementedError();

  @override
  String? get name => throw UnimplementedError();

  @override
  double get price => base.buffPurchasePrice?.toDouble() ?? 0;

  @override
  bool get selling => true;

  @override
  List<SteamInventorySticker> get stickers => throw UnimplementedError();
}
