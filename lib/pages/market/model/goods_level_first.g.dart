// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_level_first.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsLevelFirst _$GoodsLevelFirstFromJson(Map<String, dynamic> json) =>
    GoodsLevelFirst(
      json['title'] as String,
      json['icon'] as String,
    )..list = (json['list'] as List<dynamic>?)
        ?.map((e) => GoodsLevelSecond.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$GoodsLevelFirstToJson(GoodsLevelFirst instance) =>
    <String, dynamic>{
      'title': instance.title,
      'icon': instance.icon,
      'list': instance.list,
    };
