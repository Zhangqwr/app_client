import 'package:flutter/cupertino.dart';
import 'package:app_client/api/openapi.swagger.dart';
import 'package:chopper/chopper.dart' as chopper;

class TradeInfoModel extends ChangeNotifier {
  @override
  Future<chopper.Response<PackAccount>> loadData() {
    final Openapi openapi = Openapi.create(  );
    return  openapi.apiUserXxGet();
  }
}
