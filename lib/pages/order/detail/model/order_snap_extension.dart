import 'dart:convert';

import 'package:cs2go_app/widgets/accessory/model/accessory_sticker_data.dart';
import 'package:openapi/openapi.dart';

extension Extensions on OrderSnap {
  List<AccessoryStickerData>? get formattedStickers {
    return null;
    // if (sticker == null) {
    //   return null;
    // }
    // return getAccessoryStickerDataList(json.decode(sticker!));
  }
}
