import 'package:json_annotation/json_annotation.dart';
import 'goods_filter_section_item.dart';

part 'goods_filter_section.g.dart';


List<GoodsFilterSection> getGoodsFilterSectionList(List<dynamic> list){
    List<GoodsFilterSection> result = [];
    list.forEach((item){
      result.add(GoodsFilterSection.fromJson(item));
    });
    return result;
  }
@JsonSerializable()
  class GoodsFilterSection extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'title')
  String title;

  @JsonKey(name: 'list')
  List<GoodsFilterSectionItem> list;

  GoodsFilterSection(this.id,this.title,this.list,);

  factory GoodsFilterSection.fromJson(Map<String, dynamic> srcJson) => _$GoodsFilterSectionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsFilterSectionToJson(this);

}


