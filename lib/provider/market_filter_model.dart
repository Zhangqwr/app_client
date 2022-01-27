import 'dart:convert';

import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/main.dart';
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

  /// 最低价
  TextEditingController minPriceEditingController = TextEditingController();
  FocusNode minFocusNode = FocusNode();

  /// 最高价
  TextEditingController maxPriceEditingController = TextEditingController();
  FocusNode maxFocusNode = FocusNode();

  MarketFilterModel(BuildContext context) {
    currentContext = context;

    // 初始化筛选器数据
    initData();
  }

  @override
  void dispose() {
    minPriceEditingController.dispose();
    maxPriceEditingController.dispose();
    super.dispose();
  }

  // 更新选中的顶部Tab
  void setTabIndex(int index) {
    if (tabIndex != index) {
      tabIndex = index;
      endEditing();
      notifyListeners();
    }
  }

  /// 切换单个Section的展开状态
  void changeSectionOpenState(GoodsFilterSectionClassItem model) {
    model.selected = !model.selected;
    endEditing();
    notifyListeners();
  }

  /// 切换单个Item的选中状态
  void changeItemSelected(GoodsFilterSectionItem model) {
    if (model.selected == true &&
        (model.singleSelect != null && model.singleSelect == true)) {
      print("单选默认不能取消选中");
      return;
    }
    endEditing();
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
    endEditing();
    notifyListeners();
  }

  // 结束输入，让输入框失去焦点
  void endEditing() {
    maxFocusNode.unfocus();
    minFocusNode.unfocus();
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
      List<GoodsLevelFirst> loadGoodsListModels =
          value[1] as List<GoodsLevelFirst>;

      // print(filterJson);
      List<GoodsFilterSectionClass> filterList =
          getGoodsFilterSectionClassList(json.decode(filterJson));
      // List<GoodsFilterSectionClass> goodsList = getGoodsFilterSectionClassList(json.decode(goodsTypeJson));
      // print(list);
      //
      // print(9999);
      // print(filterList);

      // 遍历筛选器分类
      filterList.forEach((classItem) {
        if (classItem.key == 'price') {
          // 价格
          GoodsFilterSectionClassItem priceItem =
              GoodsFilterSectionClassItem("价格区间（元）");
          priceItem.priceConfig = true;
          classItem.list = [priceItem];
        } else if (classItem.key == "weapon") {
          List<GoodsFilterSectionClassItem> resultGoodsFilterList = [];

          // 类型
          for (final goodsFirstItem in loadGoodsListModels) {
            final filterClassItem = GoodsFilterSectionClassItem(
                goodsFirstItem.title);
            filterClassItem.selected = true;

            // 添加武器二级分类
            List<GoodsFilterSectionItem> sectionItems = [];
            if (goodsFirstItem.list != null) {
              goodsFirstItem.list!.forEach((element) {
                final sectionItem = GoodsFilterSectionItem(
                    element.title, element.icon, element.value);
                if (sectionItem.title == "全部") {
                  sectionItem.privacy_name = goodsFirstItem.title;
                }
                sectionItems.add(sectionItem);
              });
            }

            if (sectionItems.length > 0) {
              filterClassItem.list = sectionItems;
              resultGoodsFilterList.add(filterClassItem);
            }
          }
          classItem.list = resultGoodsFilterList;
        }
      });

      filterList.removeWhere(
          (element) => element.list == null || element.list!.length == 0);

      addSectionTabs(filterList);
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
      /*
      清除同级所有分类其他选中
      1、title=全部，代表全选
      2、单选模式
       */
      if (model.title == '全部' ||
          (model.singleSelect != null && model.singleSelect == true)) {
        tabs.forEach((classItem) {
          if (classItem.list != null) {
            classItem.list!.forEach((sectionItem) {
              if (sectionItem.list != null &&
                  sectionItem.list!.contains(model)) {
                sectionItem.list!.forEach((item) {
                  if (item != model && item.selected) {
                    item.selected = false;
                    selectedItems.remove(item);
                  }
                });
              }
            });
          }
        });
      }
      /*
      没有命中上边，需要处理选中跟全部同级的逻辑（选中了单个，需要把对应的全部选项给移除掉）
       */
      else {
        tabs.forEach((classItem) {
          if (classItem.list != null) {
            classItem.list!.forEach((sectionItem) {
              if (sectionItem.list != null &&
                  sectionItem.list!.contains(model)) {
                sectionItem.list!.forEach((item) {
                  if (item.title == '全部' && item.selected) {
                    item.selected = false;
                    selectedItems.remove(item);
                  }
                });
              }
            });
          }
        });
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
  Map getLastedRequestParameters() {
    final resultObject = Map();

    // 1、处理固定选项
    var minPrice = int.tryParse(minPriceEditingController.text) ?? 0;
    var maxPrice = int.tryParse(maxPriceEditingController.text) ?? 0;

    // 合规价格区间
    if (minPrice > maxPrice) {
      final temp = minPrice;
      minPrice = maxPrice;
      maxPrice = temp;
      minPriceEditingController.text = minPrice == 0 ? "" : minPrice.toString();
      maxPriceEditingController.text = maxPrice == 0 ? "" : maxPrice.toString();
    }
    if (minPrice > 0) {
      resultObject["minPrice"] = minPrice;
    }
    if (maxPrice > 0) {
      resultObject["maxPrice"] = maxPrice;
    }

    // 2、处理普通选项
    tabs.forEach((classItem) {
      if (classItem.list != null) {
        // 普通筛选结果
        List<String> filterItems = [];
        // 武器类型（就是选中了每一个分类的全部）
        List<String> goodsSelectedAllItems = [];
        // 对应全部武器类型的key
        String selectedAllKey = "type";
        String key = "";
        if (classItem.key != null) {
          key = classItem.key!;
        }

        classItem.list!.forEach((sectionItem) {
          if (sectionItem.list != null) {
            sectionItem.list!.forEach((item) {
              if (item.selected && item.title.length > 0) {
                // 武器类型比较特殊（添加的有全部，需要单独处理）
                // 识别出来是武器类型，并且选中的是全部
                if (key == "weapon" &&
                    (item.title == '全部' &&
                        item.privacy_name != null &&
                        item.privacy_name!.length > 0)) {
                  goodsSelectedAllItems.add(item.privacy_name!);
                } else {
                  filterItems.add(item.title);
                }
              }
            });
          }
        });

        String filterItemStr = Common.strListToString(filterItems);
        if (filterItemStr.length > 0 &&
            classItem.key != null &&
            classItem.key!.length > 0) {
          resultObject[classItem.key!] = filterItemStr;
        }
        if (goodsSelectedAllItems.length > 0 && selectedAllKey.length > 0) {
          String filterSelectedAllStr =
              Common.strListToString(goodsSelectedAllItems);
          if (filterSelectedAllStr.length > 0) {
            resultObject[selectedAllKey] = filterSelectedAllStr;
          }
        }
        // print(classItem.key);
        // print(filterItemStr);
      }
    });
    // print(resultObject);
    return resultObject;
  }
}
