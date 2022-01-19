// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSection _$GoodsFilterSectionFromJson(Map<String, dynamic> json) =>
    GoodsFilterSection(
      json['id'] as int,
      json['title'] as String,
      (json['list'] as List<dynamic>)
          .map(
              (e) => GoodsFilterSectionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GoodsFilterSectionToJson(GoodsFilterSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'list': instance.list,
    };
