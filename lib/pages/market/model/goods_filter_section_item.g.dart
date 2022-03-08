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
      ..privacyName = json['privacyName'] as String?
      ..singleSelect = json['singleSelect'] as bool?
      ..forbidManualCancel = json['forbidManualCancel'] as bool?
      ..defaultSelected = json['defaultSelected'] as bool?
      ..selected = json['selected'] as bool?;

Map<String, dynamic> _$GoodsFilterSectionItemToJson(
        GoodsFilterSectionItem instance) =>
    <String, dynamic>{
      'title': instance.title,
      'privacyName': instance.privacyName,
      'icon': instance.icon,
      'value': instance.value,
      'singleSelect': instance.singleSelect,
      'forbidManualCancel': instance.forbidManualCancel,
      'defaultSelected': instance.defaultSelected,
      'selected': instance.selected,
    };
