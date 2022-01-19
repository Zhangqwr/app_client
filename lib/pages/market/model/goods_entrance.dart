import 'package:json_annotation/json_annotation.dart';

part 'goods_entrance.g.dart';


List<GoodsEntrance> getGoodsEntranceList(List<dynamic> list){
  List<GoodsEntrance> result = [];
  list.forEach((item){
    result.add(GoodsEntrance.fromJson(item));
  });
  return result;
}
@JsonSerializable()
class GoodsEntrance extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'icon')
  String icon;

  GoodsEntrance(this.id,this.name,this.icon,);

  factory GoodsEntrance.fromJson(Map<String, dynamic> srcJson) => _$GoodsEntranceFromJson(srcJson);

  Map<String, dynamic> toJson() => _$GoodsEntranceToJson(this);

}


