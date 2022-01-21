// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSectionItem _$GoodsFilterSectionItemFromJson(
        Map<String, dynamic> json) =>
    GoodsFilterSectionItem(
      json['id'] as int,
      json['title'] as String,
      json['icon'] as String,
    )..selected = json['selected'] as bool;

Map<String, dynamic> _$GoodsFilterSectionItemToJson(
        GoodsFilterSectionItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'selected': instance.selected,
    };
