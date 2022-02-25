import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'accessory_sticker_data_imp.g.dart';

List<AccessoryStickerDataImp> getAccessoryStickerDataImpList(
    List<dynamic> list) {
  List<AccessoryStickerDataImp> result = [];
  list.forEach((item) {
    result.add(AccessoryStickerDataImp.fromJson(item));
  });
  return result;
}

@JsonSerializable()
class AccessoryStickerDataImp extends Object implements AccessoryStickerData {
  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'img')
  String img;

  AccessoryStickerDataImp(
    this.name,
    this.img,
  );

  factory AccessoryStickerDataImp.fromJson(Map<String, dynamic> srcJson) =>
      _$AccessoryStickerDataImpFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AccessoryStickerDataImpToJson(this);

  @override
  String get url => img;
}
