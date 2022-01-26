import 'package:json_annotation/json_annotation.dart';

part 'goods_filter_section_item.g.dart';

/*
筛选器纵向子分类的单个Item
 */
List<GoodsFilterSectionItem> getGoodsFilterSectionItemList(List<dynamic> list){
  List<GoodsFilterSectionItem> result = [];
  list.forEach((item){
    result.add(GoodsFilterSectionItem.fromJson(item));
  });
  return result;
}
@JsonSerializable()
class GoodsFilterSectionItem extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'title')
  String title;

  /// 私有名称，有的时候筛选结果显示这个（比如全部匕首，这个名称就是匕首，需要时跟name合并使用）
  @JsonKey(name: 'privacy_name')
  String? privacy_name;

  @JsonKey(name: 'icon')
  String icon;

  /// 单选模式
  @JsonKey(name: 'singleSelect')
  bool? singleSelect;

  /// 是否选中
  @JsonKey(name: 'selected')
  bool selected = false;

  GoodsFilterSectionItem(this.id,this.title,this.icon,);

  factory GoodsFilterSectionItem.fromJson(Map<String, dynamic> srcJson) => _$GoodsFilterSectionItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionItemToJson(this);

}


