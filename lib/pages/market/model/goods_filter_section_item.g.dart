// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSectionItem _$GoodsFilterSectionItemFromJson(
        Map<String, dynamic> json) =>
    GoodsFilterSectionItem(
      json['title'] as String,
      json['icon'] as String,
      json['value'] as String,
    )
      ..privacy_name = json['privacy_name'] as String?
      ..singleSelect = json['singleSelect'] as bool?
      ..defaultSelected = json['defaultSelected'] as bool?
      ..selected = json['selected'] as bool?;

Map<String, dynamic> _$GoodsFilterSectionItemToJson(
        GoodsFilterSectionItem instance) =>
    <String, dynamic>{
      'title': instance.title,
      'privacy_name': instance.privacy_name,
      'icon': instance.icon,
      'value': instance.value,
      'singleSelect': instance.singleSelect,
      'defaultSelected': instance.defaultSelected,
      'selected': instance.selected,
    };
