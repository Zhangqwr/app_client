import 'package:json_annotation/json_annotation.dart';
import './goods_filter_section_item.dart';
part 'goods_filter_section_class_item.g.dart';


List<GoodsFilterSectionClassItem> getGoodsFilterSectionClassItemList(List<dynamic> list){
  List<GoodsFilterSectionClassItem> result = [];
  list.forEach((item){
    result.add(GoodsFilterSectionClassItem.fromJson(item));
  });
  return result;
}
@JsonSerializable()
class GoodsFilterSectionClassItem extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'list')
  List<GoodsFilterSectionItem> list;

  GoodsFilterSectionClassItem(this.id,this.title,this.list);

  factory GoodsFilterSectionClassItem.fromJson(Map<String, dynamic> srcJson) => _$GoodsFilterSectionClassItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionClassItemToJson(this);

}


