

import 'package:guard/models/recover_status_entity.dart';

recoverStatusEntityFromJson(RecoverStatusEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['data'] != null) {
    data.data = (json['data'] as List)
        .map((v) => RecoverStatusData().fromJson(v))
        .toList();
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  return data;
}

Map<String, dynamic> recoverStatusEntityToJson(RecoverStatusEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['data'] = entity.data;
  data['msg'] = entity.msg;
  return data;
}

recoverStatusDataFromJson(RecoverStatusData data, Map<String, dynamic> json) {
  if (json['recover'] != null) {
    data.recover = json['recover'].toString();
  }
  if (json['available'] != null) {
    data.status = int.parse(json['available'].toString());
  }
  return data;
}

Map<String, dynamic> recoverStatusDataToJson(RecoverStatusData entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['recover'] = entity.recover;
  data['status'] = entity.status;
  return data;
}
