import 'package:json_annotation/json_annotation.dart';

part 'goods_entrance.g.dart';

List<GoodsEntrance> getGoodsEntranceList(List<dynamic> list) {
  List<GoodsEntrance> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsEntrance.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsEntrance extends Object {
  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'icon')
  String icon;

  /// 用于匹配筛选项
  @JsonKey(name: 'value')
  String value;

  GoodsEntrance(
    this.name,
    this.icon,
    this.value,
  );

  factory GoodsEntrance.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsEntranceFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsEntranceToJson(this);
}
