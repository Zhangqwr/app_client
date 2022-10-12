import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:flutter/material.dart';

class SystemMessageProvider with ChangeNotifier {
  // 小喇叭数据（首页）
  SmallHornDataModel? _smallHornHome;

  // 对外信息
  SmallHornDataModel? get smallHornHome => _smallHornHome;

  // 小喇叭数据（商城）
  SmallHornDataModel? _smallHornMarket;

  // 对外信息
  SmallHornDataModel? get smallHornMarket => _smallHornMarket;

  // 小喇叭数据（库存）
  SmallHornDataModel? _smallHornStock;

  // 对外信息
  SmallHornDataModel? get smallHornStock => _smallHornStock;

  SystemMessageProvider() {}

  // 更新首页小喇叭数据
  // data 数据
  void updateSmallHornHome(SmallHornDataModel? data) {
    _smallHornHome = data;
    notifyListeners();
  }

  // 更新商城小喇叭数据
  // data 数据
  void updateSmallHornMarket(SmallHornDataModel? data) {
    _smallHornMarket = data;
    notifyListeners();
  }

  // 更新库存小喇叭数据
  // data 数据
  void updateSmallHornStock(SmallHornDataModel? data) {
    _smallHornStock = data;
    notifyListeners();
  }

  // 清理全部信息（消息跟语言相关，切换的时候需要清理）
  void clearAllData() {
    _smallHornHome = null;
    _smallHornMarket = null;
    _smallHornStock = null;
    notifyListeners();
  }
}

late final SystemMessageProvider globalSystemMessageProvider =
    SystemMessageProvider();


