import 'package:flutter/cupertino.dart';
import 'package:guard/models/account_entity.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:sp_util/sp_util.dart';

class TradeInfoModel extends ChangeNotifier {
  @override
  Future<TradeInfoData> loadData(String objOpenid) {
    return Repository.getTradeInfo(objOpenid);
  }
}
