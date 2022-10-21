import 'package:json_annotation/json_annotation.dart';

import './goods_filter_section_item.dart';

part 'goods_filter_section_class_item.g.dart';

/*
筛选器纵向的子分类
 */
List<GoodsFilterSectionClassItem> getGoodsFilterSectionClassItemList(
    List<dynamic> list) {
  List<GoodsFilterSectionClassItem> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsFilterSectionClassItem.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsFilterSectionClassItem extends Object {
  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'value')
  String value;

  @JsonKey(name: 'list')
  List<GoodsFilterSectionItem>? list;

  // 是否已经展开选项
  @JsonKey(name: 'selected')
  bool? selected = false;

  // 价格选项(表示价格筛选)
  @JsonKey(name: 'priceConfig')
  bool? priceConfig = false;

  // 磨损区间选项(表示磨损区间筛选)
  @JsonKey(name: 'exteriorValueConfig')
  bool? exteriorValueConfig = false;

  // 渐变区间选项(表示渐变区间筛选)
  @JsonKey(name: 'fadePhaseValueConfig')
  bool? fadePhaseValueConfig = false;

  // 图案模板选项(表示图案模板筛选)
  @JsonKey(name: 'paintSpeedConfig')
  bool? paintSpeedConfig = false;

  GoodsFilterSectionClassItem(this.title, this.value);

  factory GoodsFilterSectionClassItem.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsFilterSectionClassItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionClassItemToJson(this);
}
