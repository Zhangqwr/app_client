import 'package:built_value/json_object.dart';
import 'package:json_annotation/json_annotation.dart';

part 'accessory_sticker_data.g.dart';

List<AccessoryStickerData> getAccessoryStickerDataList(List<dynamic> list) {
  List<AccessoryStickerData> result = [];
  list.forEach((item) {
    result.add(AccessoryStickerData.fromJson(item));
  });
  return result;
}

@JsonSerializable()
class AccessoryStickerData extends Object {
  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'img')
  String img;

  AccessoryStickerData(
    this.name,
    this.img,
  );

  static AccessoryStickerData mock() {
    return AccessoryStickerData('印花',
        'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png');
  }

  factory AccessoryStickerData.fromJson(Map<String, dynamic> srcJson) =>
      _$AccessoryStickerDataFromJson(srcJson);

  /// 解析接口返回的 JsonObject
  factory AccessoryStickerData.fromJsonObject(JsonObject object) =>
      _$AccessoryStickerDataFromJson(object.asMap as Map<String, dynamic>);

  Map<String, dynamic> toJson() => _$AccessoryStickerDataToJson(this);
}
