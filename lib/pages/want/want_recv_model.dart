import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:openapi/openapi.dart';

class WantRecvModel implements AccessoryCoverData, SteamStockData {
  final SteamItem base;

  WantRecvModel(this.base);

  @override
  String? get abrasionText => base.exterior;

  @override
  String get cover =>
      SteamUtils.buildImage(withToken: base.iconUrl ?? base.iconUrl ?? '');

  @override
  String? get qualityStr => base.quality;

  @override
  String? get rarityStr => base.rarity;

  @override
  double get abrasion => 0;

  @override
  AccessoryCoverData get coverData => this;

  @override
  DateTime? get lockEndDate => null;

  @override
  String? get name => base.marketName ?? base.name;

  @override
  double get price => base.steamPrice?.toDouble() ?? 0;

  @override
  bool get selling => false;

  @override
  List<SteamInventorySticker> get stickers => [];

  @override
  bool get unavailable => base.tradable == 0;
}
