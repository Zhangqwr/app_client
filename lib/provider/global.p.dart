import 'package:flutter/material.dart';

class GlobalStore extends ChangeNotifier {
  late PageController barTabsController;
  bool _grayTheme = false;

  // 首页TabBar选中Index
  int _tabBarCurrentIndex = 0;

  int get tabBarCurrentIndex => _tabBarCurrentIndex;

  // 首页TabBar相关的分页控制器
  final _tabBarPageController = PageController(initialPage: 0);

  PageController get tabBarPageController => _tabBarPageController;

  /*
  设置首页底部TabBar选中
   */
  void setTabBarCurrentIndex(int currentIndex) {
    _tabBarCurrentIndex = currentIndex;
    _tabBarPageController.jumpToPage(_tabBarCurrentIndex);
    notifyListeners();
  }

  /// 保存页面控制器
  void saveController(PageController barTabsCont) =>
      barTabsController = barTabsCont;

  /// 获取BarTabs的Controller控制器
  PageController get getBarTabsCont => barTabsController;

  /// 是否显示灰度模式主题，true为灰度, false显示原有主题颜色
  bool setGrayTheme([bool flag = false]) {
    _grayTheme = flag;
    notifyListeners();
    return _grayTheme;
  }

  /// 是否是灰度模式(一般特殊纪念日使用)
  bool get getGrayTheme => _grayTheme;
}
