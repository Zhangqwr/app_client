import 'package:guard/models/api_result_entity.dart';

apiResultEntityFromJson(ApiResultEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  return data;
}

Map<String, dynamic> apiResultEntityToJson(ApiResultEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['msg'] = entity.msg;
  return data;
}
