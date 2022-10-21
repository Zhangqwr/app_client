// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_filter_section_class_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoodsFilterSectionClassItem _$GoodsFilterSectionClassItemFromJson(
        Map<String, dynamic> json) =>
    GoodsFilterSectionClassItem(
      json['title'] as String,
      json['value'] as String,
    )
      ..list = (json['list'] as List<dynamic>?)
          ?.map(
              (e) => GoodsFilterSectionItem.fromJson(e as Map<String, dynamic>))
          .toList()
      ..selected = json['selected'] as bool?
      ..priceConfig = json['priceConfig'] as bool?
      ..exteriorValueConfig = json['exteriorValueConfig'] as bool?
      ..fadePhaseValueConfig = json['fadePhaseValueConfig'] as bool?
      ..paintSpeedConfig = json['paintSpeedConfig'] as bool?;

Map<String, dynamic> _$GoodsFilterSectionClassItemToJson(
        GoodsFilterSectionClassItem instance) =>
    <String, dynamic>{
      'title': instance.title,
      'value': instance.value,
      'list': instance.list,
      'selected': instance.selected,
      'priceConfig': instance.priceConfig,
      'exteriorValueConfig': instance.exteriorValueConfig,
      'fadePhaseValueConfig': instance.fadePhaseValueConfig,
      'paintSpeedConfig': instance.paintSpeedConfig,
    };
