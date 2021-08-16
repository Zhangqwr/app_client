import 'package:guard/models/app_version_entity.dart';

appVersionEntityFromJson(AppVersionEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'] is String
        ? int.tryParse(json['code'])
        : json['code'].toInt();
  }
  if (json['data'] != null) {
    data.data = AppVersionData().fromJson(json['data']);
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  return data;
}

Map<String, dynamic> appVersionEntityToJson(AppVersionEntity entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['code'] = entity.code;
  data['data'] = entity.data?.toJson();
  data['msg'] = entity.msg;
  return data;
}

appVersionDataFromJson(AppVersionData data, Map<String, dynamic> json) {
  if (json['appName'] != null) {
    data.appName = json['appName'].toString();
  }
  if (json['type'] != null) {
    data.type = int.parse(json['type'].toString());
  }
  if (json['buildVersion'] != null) {
    data.buildVersion = int.parse(json['buildVersion'].toString());
  }
  if (json['showVersion'] != null) {
    data.showVersion = json['showVersion'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> appVersionDataToJson(AppVersionData entity) {
  final Map<String, dynamic> data = Map<String, dynamic>();
  data['showVersion'] = entity.showVersion;
  data['buildVersion'] = entity.buildVersion;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['title'] = entity.title;
  data['appName'] = entity.appName;
  data['type'] = entity.type;
  return data;
}
