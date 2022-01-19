// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section_class_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSectionClassItem _$GoodsFilterSectionClassItemFromJson(
        Map<String, dynamic> json) =>
    GoodsFilterSectionClassItem(
      json['id'] as int,
      json['title'] as String,
      (json['list'] as List<dynamic>)
          .map(
              (e) => GoodsFilterSectionItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GoodsFilterSectionClassItemToJson(
        GoodsFilterSectionClassItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'list': instance.list,
    };
