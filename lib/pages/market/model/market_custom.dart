import 'dart:convert';
import 'dart:convert' as convert;
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/accessory/model/accessory_sticker_data.dart';
import 'package:openapi/openapi.dart';

import 'goods_filter_sort.dart';

/*
自定义Market类型，对应Market，用于进一步解析Market中的数据
 */
class MarketCustom extends Object {

  // 原始的Market信息
  Market base;

  // 解析出来的sticker信息
  List<AccessoryStickerData>? stickers;

  MarketCustom(this.base) {
    // try {
    //   stickers = getAccessoryStickerDataList(base.sticker ?? json.decode("[]"));
    // } catch (e) {
    //   Flog(e);
    // }
  }
}