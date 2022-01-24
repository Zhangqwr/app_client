import 'dart:convert';

import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_level_first.dart';
import 'package:cs2go_app/utils/common.dart';
import 'package:cs2go_app/utils/load_local_json_file.dart';
import 'package:flutter/material.dart';

/// 市场筛选相关信息Model
class MarketFilterModel with ChangeNotifier {
  late BuildContext currentContext;

  // 所有分类列表
  final List<GoodsFilterSectionClass> tabs = [];

  // 选中的item列表
  final List<GoodsFilterSectionItem> selectedItems = [];
  final List widgetKeys = [];
  var widgetHeights = [];
  var tabIndex = 0;

  MarketFilterModel(BuildContext context) {
    currentContext = context;

    // 初始化筛选器数据
    initData();
  }

  // 更新选中的顶部Tab
  void setTabIndex(int index) {
    if (tabIndex != index) {
      tabIndex = index;
      notifyListeners();
    }
  }

  /// 切换单个Section的展开状态
  void changeSectionOpenState(GoodsFilterSectionClassItem model) {
    model.selected = !model.selected;
    notifyListeners();
  }

  /// 切换单个Item的选中状态
  void changeItemSelected(GoodsFilterSectionItem model) {
    model.selected = !model.selected;
    updateSelectedItems(model);
    notifyListeners();
  }

  /// 重置全部已选内容
  void resetAllSelected() {
    selectedItems.forEach((element) {
      element.selected = false;
    });
    selectedItems.clear();
    notifyListeners();
  }

  // 添加分组数据
  void addSectionTabs(List<GoodsFilterSectionClass> newTabs) {
    tabs.addAll(newTabs);

    // 更新分组标识
    widgetKeys.clear();
    widgetKeys.addAll(tabs.map((e) => GlobalKey()).toList());

    // 清理分组高度
    widgetHeights.clear();

    // 更新全部的选中信息
    updateAllSelectedItems();

    notifyListeners();
  }

  /*加载初始化数据*/
  void initData() {
    // 解析筛选顶级分类选项
    Future<String> filterLoadStr = DefaultAssetBundle.of(currentContext)
        .loadString($AssetJsonGen().marketFilterSections);
    // 解析武器列表
    Future<List<GoodsLevelFirst>> loadGoodsList =
        LoadLocalJsonFile.loadGoodsList(currentContext);
    // Future<String> goodsTypeLoadStr = DefaultAssetBundle.of(currentContext).loadString($AssetJsonGen().goodsType);
    Future.wait([filterLoadStr, loadGoodsList]).then((value) {
      // 筛选项json字符串
      String filterJson = value[0] as String;
      // 武器分类json字符串
      List<GoodsLevelFirst> loadGoodsListModels = value[1] as List<GoodsLevelFirst>;

      // print(filterJson);
      List<GoodsFilterSectionClass> filterList =
          getGoodsFilterSectionClassList(json.decode(filterJson));
      // List<GoodsFilterSectionClass> goodsList = getGoodsFilterSectionClassList(json.decode(goodsTypeJson));
      // print(list);

      // 遍历筛选器分类
      filterList.forEach((classItem) {
        if (classItem.id == 1) {
          // 价格
          GoodsFilterSectionClassItem priceItem =
              GoodsFilterSectionClassItem(1, "价格区间（元）");
          priceItem.priceConfig = true;
          classItem.list = [priceItem];
        } else if (classItem.id == 4) {
          List<GoodsFilterSectionClassItem> resultGoodsFilterList = [];

          // 类型
          for (final goodsFirstItem in loadGoodsListModels) {
            final filterClassItem = GoodsFilterSectionClassItem(goodsFirstItem.id, goodsFirstItem.name);
            filterClassItem.selected = true;

            // 添加武器二级分类
            List<GoodsFilterSectionItem> sectionItems = [];
            if (goodsFirstItem.list != null) {
              goodsFirstItem.list!.forEach((element) {
                sectionItems.add(GoodsFilterSectionItem(
                    element.id, element.name, element.icon));
              });
            }

            print("分组长度：${sectionItems.length}");
            if (sectionItems.length > 0) {
              filterClassItem.list = sectionItems;
              resultGoodsFilterList.add(filterClassItem);
            }
          }
          classItem.list = resultGoodsFilterList;
        }
      });

      filterList.removeWhere((element) => element.list == null || element.list!.length == 0);

      addSectionTabs(filterList);

      /*

      final jsonObj = json.decode(value);
        for (int i = 0; i < jsonObj.length; i++) {
          final item = jsonObj[i];
          // 获取到一级武器分类
          if (item["level"] == 1) {
            final firstGoodsList = item["list"];
            _typeEntranceData = getGoodsEntranceList(firstGoodsList);
            print(_typeEntranceData);
            break;
          }
        }

       */

      // print(value);
    }).catchError((e) {
      print(e);
    });
  }

  // 更新当前选中的Item
  void updateSelectedItems(GoodsFilterSectionItem model) {
    if (model.selected) {
      if (!selectedItems.contains(model)) {
        selectedItems.add(model);
      }
    } else {
      if (selectedItems.contains(model)) {
        selectedItems.remove(model);
      }
    }
  }

  // 更新当前选中的全部Item
  void updateAllSelectedItems() {
    selectedItems.clear();
    tabs.forEach((classItem) {
      if (classItem.list != null) {
        classItem.list!.forEach((sectionItem) {
          if (sectionItem.list != null) {
            sectionItem.list!.forEach((item) {
              if (item.selected) {
                selectedItems.add(item);
              }
            });
          }
        });
      }
    });
  }

  // 获取当前最新的选中列表
  List<GoodsFilterSectionItem> getLastedSelectedItems() {
    List<GoodsFilterSectionItem> results = [];
    tabs.forEach((classItem) {
      if (classItem.list != null) {
        classItem.list!.forEach((sectionItem) {
          if (sectionItem.list != null) {
            sectionItem.list!.forEach((item) {
              if (item.selected) {
                results.add(item);
              }
            });
          }
        });
      }
    });
    return results;
  }

  // 获取最新的筛选请求参数
  void getLastedRequestParameters() {
    FilterRequestParameter result = FilterRequestParameter();
    tabs.forEach((classItem) {
      if (classItem.list != null) {
        List<String> filterItems = [];

        classItem.list!.forEach((sectionItem) {
          if (sectionItem.list != null) {
            sectionItem.list!.forEach((item) {
              if (item.selected && item.title.length > 0) {
                filterItems.add(item.title);
              }
            });
          }
        });

        String filterItemStr = Common.strListToString(filterItems);
        print(filterItemStr);
      }
    });
  }

  // 获取武器分类列表
  void getGoodsTypeList() {}
}
