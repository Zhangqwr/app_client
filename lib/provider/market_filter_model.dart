import 'dart:convert';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/pages/market/model/goods_level_first.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/load_local_json_file.dart';
import 'package:flutter/material.dart';

/// 市场筛选相关信息Model
class MarketFilterModel with ChangeNotifier {
  late BuildContext currentContext;

  // 所有分类列表
  final List<GoodsFilterSectionClass> tabs = [];

  // 选中的item列表
  final List<FilterSelectedItem> selectedItems = [];
  final List<GlobalKey> widgetKeys = [];
  List<double> widgetHeights = [];
  var tabIndex = 0;

  // 初始化关键字(用于分类详情页面，筛选出单个的武器类型)
  String? _initialValue;

  // 价格区间
  /// 最低价
  TextEditingController minPriceEditingController = TextEditingController();
  FocusNode minFocusNode = FocusNode();

  /// 最高价
  TextEditingController maxPriceEditingController = TextEditingController();
  FocusNode maxFocusNode = FocusNode();

  // 图案模板
  TextEditingController paintSeedEditingController = TextEditingController();
  FocusNode paintSeedFocusNode = FocusNode();

  // 磨损区间
  /// 最低磨损值
  TextEditingController minExteriorValueEditingController =
      TextEditingController();
  FocusNode minExteriorValueFocusNode = FocusNode();

  /// 最高磨损值
  TextEditingController maxExteriorValueEditingController =
      TextEditingController();
  FocusNode maxExteriorValueFocusNode = FocusNode();

  // 初始化之后，必须手动调用初始化数据方法（异步方法）
  MarketFilterModel(BuildContext context, {String? initialValue}) {
    currentContext = context;
    _initialValue = initialValue;

    // 添加图案模板输入框的焦点监听
    paintSeedFocusNode.addListener(() {
      if (paintSeedFocusNode.hasFocus) {
      } else {
        final value = int.parse(paintSeedEditingController.text);

        // 图案模板输入有效
        if (!(value < 0 || value > 1000)) {
          Flog('设置搜索模板$value');
        } else {
          Flog('输入的模板代码无效');
        }
        paintSeedEditingController.text = '';
      }
    });
  }

  @override
  void dispose() {
    minPriceEditingController.dispose();
    maxPriceEditingController.dispose();
    minExteriorValueEditingController.dispose();
    maxExteriorValueEditingController.dispose();
    paintSeedEditingController.dispose();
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
    model.selected = model.selected == null ? true : !(model.selected!);
    endEditing();
    notifyListeners();
  }

  /// 根据选项的value值进行选中
  /// 返回值，如果当前对象被成功选中，那么返回对应的value
  String? changeItemSelectedByValue(String value) {
    String? selectedValue;
    outerLoop:
    for (final classItem in tabs) {
      if (classItem.list != null) {
        for (final sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (final item in sectionItem.list!) {
              if (item.value == value) {
                // 单选模式下，有可能选不中（点击已选中的item）
                changeItemSelected(item);
                if (item.selected == true) {
                  selectedValue = item.value;
                }
                continue outerLoop;
              }
            }
          }
        }
      }
    }
    return selectedValue;
  }

  /*
  通过选中结果视图，取消选中的内容
  itemModel 选中的Item
   */
  void cancelSelectedItem(FilterSelectedItem itemModel) {
    if (itemModel.isSpecialData == false) {
      if (itemModel.commonData != null) {
        changeItemSelected(itemModel.commonData!);
      }
    } else {
      selectedItems.remove(itemModel);
      Flog('针对特殊的选择内容，需要特殊处理，eg：清理输入框内容等');
    }
  }

  /// 切换单个Item的选中状态
  void changeItemSelected(GoodsFilterSectionItem model) {
    if (model.selected == true && model.singleSelect == true && model.forbidManualCancel == true) {
      Flog("单选默认不能取消选中");
      return;
    }
    endEditing();
    model.selected = model.selected == null ? true : !(model.selected!);
    updateSelectedItems(model);
    notifyListeners();
  }

  /// 重置全部已选内容
  void resetAllSelected() {
    // 清空输入框内容
    minPriceEditingController.text = '';
    maxPriceEditingController.text = '';
    minExteriorValueEditingController.text = '';
    maxExteriorValueEditingController.text = '';
    paintSeedEditingController.text = '';
    // 清空展示出来的筛选项
    selectedItems.clear();
    for (var classItem in tabs) {
      if (classItem.list != null) {
        for (var sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (var item in sectionItem.list!) {
              if (item.defaultSelected != null &&
                  item.defaultSelected == true) {
                item.selected = true;
                selectedItems.add(FilterSelectedItem(commonData: item));
              } else {
                item.selected = false;
              }
            }
          }
        }
      }
    }
    endEditing();
    notifyListeners();
  }

  // 结束输入，让输入框失去焦点
  void endEditing() {
    maxFocusNode.unfocus();
    minFocusNode.unfocus();
    maxExteriorValueFocusNode.unfocus();
    minExteriorValueFocusNode.unfocus();
    paintSeedFocusNode.unfocus();
  }

  // 添加分组数据
  void addSectionTabs(List<GoodsFilterSectionClass> newTabs) {
    tabs.addAll(newTabs);

    // 更新分组标识
    widgetKeys.clear();
    widgetKeys.addAll(tabs.map((e) => GlobalKey()).toList());

    Flog(123);
    Flog(tabs);

    // 清理分组高度
    widgetHeights.clear();

    // 更新全部的选中信息
    updateAllSelectedItems();

    notifyListeners();
  }

  /*加载初始化数据*/
  Future<void> initData() async {
    // 解析筛选顶级分类选项
    Future<String> filterLoadStr = DefaultAssetBundle.of(currentContext)
        .loadString(const $AssetJsonGen().marketFilterSections);
    // 解析武器列表
    Future<List<GoodsLevelFirst>> loadGoodsList =
        LoadLocalJsonFile.loadGoodsList(currentContext);

    await Future.wait([filterLoadStr, loadGoodsList]).then((value) {
      // 筛选项json字符串
      String filterJson = value[0] as String;
      // 武器分类json字符串
      List<GoodsLevelFirst> loadGoodsListModels =
          value[1] as List<GoodsLevelFirst>;

      List<GoodsFilterSectionClass> filterList = [];

      try {
        List<dynamic> filterJsonList = json.decode(filterJson) as List;
        filterList = getGoodsFilterSectionClassList(filterJsonList);
      } catch (e) {
        Flog('筛选类型解析报错 $e', mode: FLogMode.error);
      }

      // 遍历筛选器分类
      for (var classItem in filterList) {
        if (classItem.key == 'price') {
          // 价格
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("价格区间（元）");
          item.priceConfig = true;
          classItem.list = [item];
        } else if (classItem.key == 'test_exterior_value') {
          // 磨损区间
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("磨损区间");
          item.exteriorValueConfig = true;
          classItem.list = [item];
        } else if (classItem.key == 'test_paint_seed') {
          // 图案模板
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("图案模板");
          item.paintSpeedConfig = true;
          classItem.list = [item];
        } else if (classItem.key == 'stickers') {
          // 印花
          configListWithSingleSelect(classItem);
        } else if (classItem.key == 'cloth_chapter') {
          // 布章
          configListWithSingleSelect(classItem);
        } else if (classItem.key == 'rename') {
          // 名称
          configListWithSingleSelect(classItem);
        } else if (classItem.key == "weapon") {
          // 物品类型
          List<GoodsFilterSectionClassItem> resultGoodsFilterList = [];

          // 类型
          for (final goodsFirstItem in loadGoodsListModels) {
            final filterClassItem =
                GoodsFilterSectionClassItem(goodsFirstItem.title);

            // 默认展开
            filterClassItem.selected = true;

            // 添加武器二级分类
            List<GoodsFilterSectionItem> sectionItems = [];
            if (goodsFirstItem.list != null) {
              // 是否应该添加当前这个列表(默认需要添加)
              bool shouldAddCurrentList = true;
              // 如果是分类页面的筛选，武器属于单选
              bool singleSelect = false;

              // 筛选值有效，说明是分类详情页面的筛选项
              if (_initialValue != null && _initialValue!.isNotEmpty) {
                final resultList = goodsFirstItem.list!
                    .where((element) => element.value == _initialValue);
                if (resultList.isNotEmpty) {
                  shouldAddCurrentList = true;
                  singleSelect = true;
                } else {
                  shouldAddCurrentList = false;
                }
              }

              if (shouldAddCurrentList) {
                for (var element in goodsFirstItem.list!) {
                  final sectionItem = GoodsFilterSectionItem(
                      element.title, element.icon, element.value);
                  if (sectionItem.title == "全部") {
                    sectionItem.privacyName = goodsFirstItem.title;
                  }
                  sectionItem.singleSelect = singleSelect;
                  if (singleSelect) {
                    sectionItem.forbidManualCancel = true;
                    sectionItem.defaultSelected =
                        sectionItem.value == _initialValue;
                    sectionItem.selected = sectionItem.defaultSelected!;
                  }
                  sectionItems.add(sectionItem);
                }
              }
            }

            // 有有效数据，才添加此分类
            if (sectionItems.isNotEmpty) {
              filterClassItem.list = sectionItems;
              resultGoodsFilterList.add(filterClassItem);
            }
          }
          classItem.list = resultGoodsFilterList;
        }
      }

      filterList.removeWhere(
          (element) => element.list == null || element.list!.isEmpty);

      addSectionTabs(filterList);
    }).catchError((e) {
      Flog(e.toString());
    });
  }

  /*

   */
  void configListWithSingleSelect(GoodsFilterSectionClass classItem) {
    if (classItem.list != null) {
      for (var sectionClassItem in classItem.list!) {
        if (sectionClassItem.list != null) {
          for (var sectionItem in sectionClassItem.list!) {
            sectionItem.singleSelect = true;
          }
        }
      }
    }
  }

  // 更新当前选中的Item
  void updateSelectedItems(GoodsFilterSectionItem model) {
    if (model.selected == true) {
      bool hadAdd = false;
      for (final item in selectedItems) {
        if (!item.isSpecialData && item.commonData == model) {
          hadAdd = true;
        }
      }
      if (hadAdd == false) {
        selectedItems.add(FilterSelectedItem(commonData: model));
      }
      /*
      清除同级所有分类其他选中
      1、title=全部，代表全选
      2、单选模式
       */
      if (model.title == '全部' || model.singleSelect == true) {
        for (var classItem in tabs) {
          if (classItem.list != null) {
            for (var sectionItem in classItem.list!) {
              if (sectionItem.list != null &&
                  sectionItem.list!.contains(model)) {
                for (var item in sectionItem.list!) {
                  if (item != model && item.selected == true) {
                    item.selected = false;
                    removeSelectedItem(item);
                  }
                }
              }
            }
          }
        }
      }
      /*
      没有命中上边，需要处理选中跟全部同级的逻辑（选中了单个，需要把对应的全部选项给移除掉）
       */
      else {
        for (var classItem in tabs) {
          if (classItem.list != null) {
            for (var sectionItem in classItem.list!) {
              if (sectionItem.list != null &&
                  sectionItem.list!.contains(model)) {
                for (var item in sectionItem.list!) {
                  if (item.title == '全部' && item.selected == true) {
                    item.selected = false;
                    removeSelectedItem(item);
                  }
                }
              }
            }
          }
        }
      }
    } else {
      removeSelectedItem(model);
    }
  }

  /*
  删除某一个已选中的数据
  item 真实的数据Model
   */
  void removeSelectedItem(dynamic item) {
    for (final itemModel in selectedItems) {
      if (!itemModel.isSpecialData && itemModel.commonData == item) {
        selectedItems.remove(itemModel);
        break;
      }
    }
  }

  // 更新当前选中的全部Item
  void updateAllSelectedItems() {
    selectedItems.clear();
    for (var classItem in tabs) {
      if (classItem.list != null) {
        for (var sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (var item in sectionItem.list!) {
              if (item.selected == true) {
                selectedItems.add(FilterSelectedItem(commonData: item));
              }
            }
          }
        }
      }
    }
  }

  // 获取当前最新的选中列表
  List<GoodsFilterSectionItem> getLastedSelectedItems() {
    List<GoodsFilterSectionItem> results = [];
    for (var classItem in tabs) {
      if (classItem.list != null) {
        for (var sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (var item in sectionItem.list!) {
              if (item.selected == true) {
                results.add(item);
              }
            }
          }
        }
      }
    }
    return results;
  }

  // 获取最新的筛选请求参数
  Map<dynamic, dynamic> getLastedRequestParameters() {
    final resultObject = {};

    // TODO: 继续处理磨损区间的请求参数(选单个值是有效的，代表大于等于、小于等于)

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
      resultObject["minPrice"] = minPrice.toString();
    }
    if (maxPrice > 0) {
      resultObject["maxPrice"] = maxPrice.toString();
    }

    // 2、处理普通选项
    for (var classItem in tabs) {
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

        for (var sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (var item in sectionItem.list!) {
              if (item.selected == true && item.title.isNotEmpty) {
                // 武器类型比较特殊（添加的有全部，需要单独处理）
                // 识别出来是武器类型，并且选中的是全部
                if (key == "weapon" &&
                    (item.title == '全部' &&
                        item.privacyName != null &&
                        item.privacyName!.isNotEmpty)) {
                  goodsSelectedAllItems.add(item.privacyName!);
                } else {
                  filterItems.add(item.title);
                }
              }
            }
          }
        }

        String filterItemStr = filterItems.join(',');
        // Flog('筛选参数key：${classItem.key}');
        // 筛选项的key有效
        if (classItem.key != null && classItem.key!.isNotEmpty) {
          // 选中的有筛选项
          if (filterItemStr.isNotEmpty) {
            resultObject[classItem.key] = filterItemStr;
          }
          // 没有
          else {
            resultObject[classItem.key] = null;
          }
        }

        if (goodsSelectedAllItems.isNotEmpty && selectedAllKey.isNotEmpty) {
          String filterSelectedAllStr = goodsSelectedAllItems.join(',');
          if (filterSelectedAllStr.isNotEmpty) {
            resultObject[selectedAllKey] = filterSelectedAllStr;
          }
        }
        // Flog(classItem.key);
        // Flog(filterItemStr);
      }
    }
    // Flog(resultObject);
    return resultObject;
  }
}
