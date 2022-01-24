// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_level_first.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsLevelFirst _$GoodsLevelFirstFromJson(Map<String, dynamic> json) =>
    GoodsLevelFirst(
      json['id'] as int,
      json['name'] as String,
      json['icon'] as String,
    )..list = (json['list'] as List<dynamic>?)
        ?.map((e) => GoodsLevelSecond.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$GoodsLevelFirstToJson(GoodsLevelFirst instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'list': instance.list,
    };
