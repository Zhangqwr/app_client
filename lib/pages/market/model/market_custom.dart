import 'package:openapi/openapi.dart';

/*
自定义Market类型，对应Market，用于进一步解析Market中的数据
 */
class MarketCustom extends Object {
  // 原始的Market信息
  Market base;

  // 解析出来的sticker信息
  List<SteamInventorySticker>? stickers;

  MarketCustom(this.base) {
    // try {
    //   stickers = getAccessoryStickerDataList(base.sticker ?? json.decode("[]"));
    // } catch (e) {
    //   Flog(e);
    // }
  }
}
