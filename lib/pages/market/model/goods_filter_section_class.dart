import 'package:json_annotation/json_annotation.dart';
import './goods_filter_section_class_item.dart';
part 'goods_filter_section_class.g.dart';


List<GoodsFilterSectionClass> getGoodsFilterSectionClassList(List<dynamic> list){
  List<GoodsFilterSectionClass> result = [];
  list.forEach((item){
    result.add(GoodsFilterSectionClass.fromJson(item));
  });
  return result;
}
@JsonSerializable()
class GoodsFilterSectionClass extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'list')
  List<GoodsFilterSectionClassItem> list;

  GoodsFilterSectionClass(this.id,this.title,this.list);

  factory GoodsFilterSectionClass.fromJson(Map<String, dynamic> srcJson) => _$GoodsFilterSectionClassFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionClassToJson(this);

}


