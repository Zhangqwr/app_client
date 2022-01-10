import 'package:flutter/material.dart';

/// 市场筛选相关信息Model
class MarketFilterModel with ChangeNotifier {
  final tabs = ['风画庭', '雨韵舍', '雷鸣殿', '电疾堂', '霜寒阁', '雪月楼'];
  final widgetKeys = [];
  var widgetHeights = [];
  var tabIndex = 0;

  MarketFilterModel() {
    print('初始化');
    widgetKeys.addAll(tabs.map((e) => GlobalKey()).toList());
  }

  // 更新全局主题样式
  void setTabIndex(int index) {
    if (tabIndex != index) {
      tabIndex = index;
      notifyListeners();
    }
  }
}
