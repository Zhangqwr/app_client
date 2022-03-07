import 'package:json_annotation/json_annotation.dart';

part 'goods_filter_sort.g.dart';

List<GoodsFilterSort> getGoodsFilterSortList(List<dynamic> list) {
  List<GoodsFilterSort> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsFilterSort.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsFilterSort extends Object {
  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'key')
  int key;

  GoodsFilterSort(
    this.title,
    this.key,
  );

  factory GoodsFilterSort.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsFilterSortFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSortToJson(this);
}
