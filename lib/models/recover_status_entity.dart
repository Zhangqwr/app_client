import 'package:guard/generated/json/base/json_convert_content.dart';

class RecoverStatusEntity with JsonConvert<RecoverStatusEntity> {
  late int code;
  List<RecoverStatusData>? data;
  late String msg;
}

class RecoverStatusData with JsonConvert<RecoverStatusData> {
  String? recover;
  int? status;
}
