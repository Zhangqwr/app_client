import 'package:json_annotation/json_annotation.dart';

part 'market_description.g.dart';

List<MarketDescription> getMarketDescriptionList(List<dynamic> list) {
  List<MarketDescription> result = [];
  list.forEach((item) {
    // ignore: argument_type_not_assignable
    result.add(MarketDescription.fromJson(item));
  });
  return result;
}

@JsonSerializable()
class MarketDescription extends Object {
  @JsonKey(name: 'type')
  String type;

  @JsonKey(name: 'value')
  String value;

  @JsonKey(name: 'color')
  String? color;

  MarketDescription(
    this.type,
    this.value,
    this.color,
  );

  factory MarketDescription.fromJson(Map<String, dynamic> srcJson) =>
      _$MarketDescriptionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MarketDescriptionToJson(this);
}
