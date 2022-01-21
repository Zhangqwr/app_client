import 'package:json_annotation/json_annotation.dart';
import './goods_level_third.dart';

part 'goods_level_second.g.dart';

/*
武器_二级
 */
List<GoodsLevelSecond> getGoodsLevelSecondList(List<dynamic> list) {
  List<GoodsLevelSecond> result = [];
  list.forEach((item) {
    result.add(GoodsLevelSecond.fromJson(item));
  });
  return result;
}

@JsonSerializable()
class GoodsLevelSecond extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'icon')
  String icon;

  @JsonKey(name: 'list')
  List<GoodsLevelThird>? list;

  GoodsLevelSecond(
    this.id,
    this.name,
    this.icon,
  );

  factory GoodsLevelSecond.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsLevelSecondFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsLevelSecondToJson(this);
}
