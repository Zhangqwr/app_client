// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_description.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketDescription _$MarketDescriptionFromJson(Map<String, dynamic> json) =>
    MarketDescription(
      json['type'] as String,
      json['value'] as String,
      json['color'] as String?,
    );

Map<String, dynamic> _$MarketDescriptionToJson(MarketDescription instance) =>
    <String, dynamic>{
      'type': instance.type,
      'value': instance.value,
      'color': instance.color,
    };
