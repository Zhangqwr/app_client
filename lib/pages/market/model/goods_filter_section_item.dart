import 'package:json_annotation/json_annotation.dart';

part 'goods_filter_section_item.g.dart';

/*
筛选器纵向子分类的单个Item
 */
List<GoodsFilterSectionItem> getGoodsFilterSectionItemList(List<dynamic> list) {
  List<GoodsFilterSectionItem> result = [];
  for (var item in list) {
    // ignore: argument_type_not_assignable
    result.add(GoodsFilterSectionItem.fromJson(item));
  }
  return result;
}

@JsonSerializable()
class GoodsFilterSectionItem extends Object {
  @JsonKey(name: 'title')
  String title;

  /// 私有名称，有的时候筛选结果显示这个（比如全部匕首，这个名称就是匕首，需要时跟name合并使用）
  @JsonKey(name: 'privacyName')
  String? privacyName;

  @JsonKey(name: 'icon')
  String icon;

  @JsonKey(name: 'value')
  String value;

  /// 是否是全部按钮（用于普通选择模式下，点击全部，会将其他选中的清除）
  @JsonKey(name: 'isALL')
  bool? isALL;

  /// 单选模式
  @JsonKey(name: 'singleSelect')
  bool? singleSelect;

  /// 禁止手动取消（单选模式下有关）
  @JsonKey(name: 'forbidManualCancel')
  bool? forbidManualCancel;

  /// 默认选中（用于重置时，还能选中；当前用于分类筛选页面的默认选中内容）
  @JsonKey(name: 'defaultSelected')
  bool? defaultSelected = false;

  /// 是否选中
  @JsonKey(name: 'selected')
  bool? selected = false;

  GoodsFilterSectionItem(
      {required this.title, required this.icon, required this.value});

  factory GoodsFilterSectionItem.fromJson(Map<String, dynamic> srcJson) =>
      _$GoodsFilterSectionItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionItemToJson(this);
}
