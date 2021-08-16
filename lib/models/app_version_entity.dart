import 'package:guard/generated/json/base/json_convert_content.dart';

class AppVersionEntity with JsonConvert<AppVersionEntity> {
  late int code;
  AppVersionData? data;
  late String msg;
}

class AppVersionData with JsonConvert<AppVersionData> {
  String? title;
  int? buildVersion;
  String? showVersion;
  String? description;
  String? url;
  String? appName;
  int? type;


}
