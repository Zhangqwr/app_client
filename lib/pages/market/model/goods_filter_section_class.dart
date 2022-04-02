import 'package:json_annotation/json_annotation.dart';

import './goods_filter_section_class_item.dart';

part 'goods_filter_section_class.g.dart';

/*
筛选器顶部分类（可能包含多个子分类）
 */
List<GoodsFilterSectionClass> getGoodsFilterSectionClassList(
    List<dynamic> list) {
  List<GoodsFilterSectionClass> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsFilterSectionClass.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsFilterSectionClass extends Object {
  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'key')
  String? key;

  @JsonKey(name: 'list')
  List<GoodsFilterSectionClassItem>? list;

  GoodsFilterSectionClass({required this.title, this.key, this.list});

  factory GoodsFilterSectionClass.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsFilterSectionClassFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionClassToJson(this);
}
