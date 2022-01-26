// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_level_second.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsLevelSecond _$GoodsLevelSecondFromJson(Map<String, dynamic> json) =>
    GoodsLevelSecond(
      json['id'] as int,
      json['name'] as String,
      json['icon'] as String,
    )
      ..privacy_name = json['privacy_name'] as String?
      ..list = (json['list'] as List<dynamic>?)
          ?.map((e) => GoodsLevelThird.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GoodsLevelSecondToJson(GoodsLevelSecond instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'privacy_name': instance.privacy_name,
      'icon': instance.icon,
      'list': instance.list,
    };
