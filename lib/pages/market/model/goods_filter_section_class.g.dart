// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSectionClass _$GoodsFilterSectionClassFromJson(
        Map<String, dynamic> json) =>
    GoodsFilterSectionClass(
      json['id'] as int,
      json['title'] as String,
    )
      ..key = json['key'] as String?
      ..list = (json['list'] as List<dynamic>?)
          ?.map((e) =>
              GoodsFilterSectionClassItem.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GoodsFilterSectionClassToJson(
        GoodsFilterSectionClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'key': instance.key,
      'list': instance.list,
    };
