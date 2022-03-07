import 'package:json_annotation/json_annotation.dart';

part 'goods_level_second.g.dart';

/*
武器_二级
 */
List<GoodsLevelSecond> getGoodsLevelSecondList(List<dynamic> list) {
  List<GoodsLevelSecond> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsLevelSecond.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsLevelSecond extends Object {
  @JsonKey(name: 'title')
  String title;

  // 唯一标识
  @JsonKey(name: 'value')
  String value;

  @JsonKey(name: 'icon')
  String icon;

  GoodsLevelSecond(
    this.title,
    this.value,
    this.icon,
  );

  factory GoodsLevelSecond.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsLevelSecondFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsLevelSecondToJson(this);
}
