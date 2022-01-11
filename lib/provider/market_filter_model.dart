import 'package:app_client/pages/market/model/filterItem.dart';
import 'package:app_client/pages/market/model/filterSectionItem.dart';
import 'package:flutter/material.dart';

/// 市场筛选相关信息Model
class MarketFilterModel with ChangeNotifier {
  final List<FilterSectionItemModel> tabs = [];
  final List widgetKeys = [];
  var widgetHeights = [];
  var tabIndex = 0;

  MarketFilterModel() {
    print('初始化');

    // 初始化价格
    final priceItemModel = FilterSectionItemModel();
    priceItemModel.priceConfig = true;
    priceItemModel.title = '价格';
    priceItemModel.subTitle = '价格区间（元）';

    addSectionTabs([priceItemModel]);

    initData();
  }

  // 更新全局主题样式
  void setTabIndex(int index) {
    if (tabIndex != index) {
      tabIndex = index;
      notifyListeners();
    }
  }

  /// 切换单个Section的展开状态
  void changeSectionOpenState(FilterSectionItemModel model) {
    model.selected = !model.selected;
    notifyListeners();
  }

  /// 切换单个Item的选中状态
  void changeItemSelected(FilterItemModel model) {
    model.selected = !model.selected;
    notifyListeners();
  }

  /// 重置全部已选内容
  void resetAllSelected() {
    tabs.forEach((element) {
      if (element.lists != null) {
        element.lists!.forEach((item) {
          item.selected = false;
        });
      }
    });
    notifyListeners();
  }

  // 添加分组数据
  void addSectionTabs(List<FilterSectionItemModel> newTabs) {
    tabs.addAll(newTabs);

    // 更新分组标识
    widgetKeys.clear();
    widgetKeys.addAll(tabs.map((e) => GlobalKey()).toList());

    // 清理分组高度
    widgetHeights.clear();
    notifyListeners();
  }

  /*加载初始化数据*/
  void initData() {
    Future.delayed(const Duration(milliseconds: 2000), () {

      //初始化类别
      final priceItemModel2 = FilterSectionItemModel();
      priceItemModel2.title = '类别';
      final itemModel = FilterItemModel();
      itemModel.icon = 'https://via.placeholder.com/90x90';
      itemModel.name = '普通';
      final itemModel2 = FilterItemModel();
      itemModel2.icon = 'https://via.placeholder.com/90x90';
      itemModel2.name = '纪念品';
      priceItemModel2.lists = [itemModel, itemModel2];

      addSectionTabs([priceItemModel2]);

    });
  }
}
