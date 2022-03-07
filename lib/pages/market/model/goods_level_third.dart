import 'package:json_annotation/json_annotation.dart';

part 'goods_level_third.g.dart';

/*
武器_三级
 */
List<GoodsLevelThird> getGoodsLevelThirdList(List<dynamic> list) {
  List<GoodsLevelThird> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsLevelThird.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsLevelThird extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'icon')
  String icon;

  GoodsLevelThird(this.id, this.name, this.icon);

  factory GoodsLevelThird.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsLevelThirdFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsLevelThirdToJson(this);
}
