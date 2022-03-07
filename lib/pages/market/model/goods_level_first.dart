import 'package:json_annotation/json_annotation.dart';

import './goods_level_second.dart';

part 'goods_level_first.g.dart';

/*
武器_一级
 */
List<GoodsLevelFirst> getGoodsLevelFirstList(List<dynamic> list) {
  List<GoodsLevelFirst> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsLevelFirst.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsLevelFirst extends Object {
  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'icon')
  String icon;

  @JsonKey(name: 'list')
  List<GoodsLevelSecond>? list;

  GoodsLevelFirst(
    this.title,
    this.icon,
  );

  factory GoodsLevelFirst.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsLevelFirstFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsLevelFirstToJson(this);
}
