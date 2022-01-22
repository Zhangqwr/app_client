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

  @JsonKey(name: 'icon')
  String icon;

  @JsonKey(name: 'selected')
  bool selected = false;

  GoodsFilterSectionItem(this.id,this.title,this.icon,);

  factory GoodsFilterSectionItem.fromJson(Map<String, dynamic> srcJson) => _$GoodsFilterSectionItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionItemToJson(this);

}


