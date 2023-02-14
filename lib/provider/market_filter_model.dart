import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item.dart';
import 'package:cs2go_app/pages/market/model/filter_selected_item_data.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_class_item.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/text_field_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 市场筛选相关信息Model
class MarketFilterModel with ChangeNotifier {
  late BuildContext currentContext;

  /// 用来表示是否初始化成功
  bool initSuc = false;

  /// 没有数据
  bool emptyData = false;

  // 需要特殊处理的key（价格、图案模板、磨损区间、渐变区间）（在解析时，没有子数据，需要自行添加）
  final specialKeys = specialFilterKeys;

  // 所有分类列表
  final List<GoodsFilterSectionClass> tabs = [];

  // 选中的item列表
  final List<FilterSelectedItem> selectedItems = [];
  final List<GlobalKey> widgetKeys = [];
  List<double> widgetHeights = [];
  var tabIndex = 0;

  // 初始化关键字(用于分类详情页面，筛选出单个的武器类型)
  final String? initialValue;

  // 从全部筛选项中根据initialValue筛选出需要显示的列表（用于分类详情页面顶部）
  final List<GoodsFilterSectionItem> relationItems = [];

  // 初始化关键字(用于单个Steam物品在售详情页筛选器)
  final String? initialMarketHashName;

  // 价格区间
  /// 最低价
  TextEditingController minPriceEditingController = TextEditingController();
  FocusNode minFocusNode = FocusNode();

  double? get minPrice => double.tryParse(minPriceEditingController.text);

  /// 最高价
  TextEditingController maxPriceEditingController = TextEditingController();
  FocusNode maxFocusNode = FocusNode();

  double? get maxPrice => double.tryParse(maxPriceEditingController.text);

  // 图案模板
  TextEditingController paintSeedEditingController = TextEditingController();
  FocusNode paintSeedFocusNode = FocusNode();

  // 磨损区间
  /// 最低磨损值
  TextEditingController minExteriorValueEditingController =
      TextEditingController();
  FocusNode minExteriorValueFocusNode = FocusNode();

  double? get minExterior =>
      double.tryParse(minExteriorValueEditingController.text);

  /// 最高磨损值
  TextEditingController maxExteriorValueEditingController =
      TextEditingController();
  FocusNode maxExteriorValueFocusNode = FocusNode();

  double? get maxExterior =>
      double.tryParse(maxExteriorValueEditingController.text);

  // 渐变区间
  /// 最低渐变值
  TextEditingController minFadePhaseValueEditingController =
      TextEditingController();
  FocusNode minFadePhaseValueFocusNode = FocusNode();

  double? get minFadePhase =>
      double.tryParse(minFadePhaseValueEditingController.text);

  /// 最高渐变值
  TextEditingController maxFadePhaseValueEditingController =
      TextEditingController();
  FocusNode maxFadePhaseValueFocusNode = FocusNode();

  double? get maxFadePhase =>
      double.tryParse(maxFadePhaseValueEditingController.text);

  // 用于统计最终结果的所包含的武器类型
  Set<String> hadSelectedWeaponType = new Set();

  /// 款式筛选项，用于在售列表等固定筛选项数据同步使用
  GoodsFilterSectionClassItem? itemFilterPhase;

  /*
   初始化之后，必须手动调用初始化数据方法（异步方法）
   */
  MarketFilterModel(
    BuildContext context, {
    this.initialValue,
    this.initialMarketHashName,
  }) {
    currentContext = context;

    // 监听输入事件
    _addTextFieldListeners();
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

  /*
  对特殊的输入框添加监听
   */
  void _addTextFieldListeners() {
    // 添加最低价输入框的焦点监听
    minFocusNode.addListener(() {
      if (!minFocusNode.hasFocus) {
        CustomTextFieldDefines.clearLastDecimalPoint(minPriceEditingController);
        final value = minPrice;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最低价无效');
          minPriceEditingController.text = '';
        }
        uploadPriceConfig();
      }
    });

    // 添加最高价输入框的焦点监听
    maxFocusNode.addListener(() {
      if (!maxFocusNode.hasFocus) {
        CustomTextFieldDefines.clearLastDecimalPoint(minPriceEditingController);
        final value = maxPrice;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最高价无效');
          maxPriceEditingController.text = '';
        }
        uploadPriceConfig();
      }
    });

    // 添加最低磨损度输入框的焦点监听
    minExteriorValueFocusNode.addListener(() {
      if (!minExteriorValueFocusNode.hasFocus) {
        final value = minExterior;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最低磨损区间无效');
          minExteriorValueEditingController.text = '';
        }
        uploadExteriorConfig();
      }
    });

    // 添加最高磨损度输入框的焦点监听
    maxExteriorValueFocusNode.addListener(() {
      if (!maxExteriorValueFocusNode.hasFocus) {
        final value = maxExterior;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最高磨损区间无效');
          maxExteriorValueEditingController.text = '';
        }
        uploadExteriorConfig();
      }
    });

    // 添加最低渐变输入框的焦点监听
    minFadePhaseValueFocusNode.addListener(() {
      if (!minFadePhaseValueFocusNode.hasFocus) {
        final value = minFadePhase;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最低渐变区间无效');
          minFadePhaseValueEditingController.text = '';
        }
        uploadFadePhaseConfig();
      }
    });

    // 添加最高渐变输入框的焦点监听
    maxFadePhaseValueFocusNode.addListener(() {
      if (!maxFadePhaseValueFocusNode.hasFocus) {
        final value = maxFadePhase;
        // 价格输入有效
        if (!(value != null && value >= 0)) {
          Log.d('输入的最高渐变区间无效');
          maxFadePhaseValueEditingController.text = '';
        }
        uploadFadePhaseConfig();
      }
    });

    // 添加图案模板输入框的焦点监听
    paintSeedFocusNode.addListener(() {
      if (!paintSeedFocusNode.hasFocus) {
        uploadPaintSeedConfig();
      }
    });
  }

  /*
   更新图案模板配置
   */
  void uploadPaintSeedConfig() {
    String name = '';
    this.tabs.forEach((element) {
      if (element.key == keyFilterPaintSeed) {
        name = element.title;
      }
    });
    var value = int.tryParse(paintSeedEditingController.text);

    clearSelectedSpecialDataByKey(keyFilterPaintSeed);
    if (value != null) {
      if (value < 0) {
        value = 0;
      } else if (value > 1000) {
        value = 1000;
      }
      Log.d('设置搜索模板$value');
      FilterSelectedItemData model = FilterSelectedItemData(
          key: keyFilterPaintSeed, title: '$name$value', value: '$value');
      selectedItems.add(FilterSelectedItem(specialData: model));
      paintSeedEditingController.text = '$value';
    }
    notifyListeners();
  }

  /*
   更新价格区间配置
   */
  void uploadPriceConfig() {
    double? minValue = minPrice;
    double? maxValue = maxPrice;
    String? showTitle;
    if (minValue != null && maxValue != null) {
      // 交换区间大小
      if (minValue > maxValue) {
        final temp = minValue;
        minValue = maxValue;
        maxValue = temp;
        minPriceEditingController.text = '$minValue';
        maxPriceEditingController.text = '$maxValue';
      }
      showTitle = '$minValue-$maxValue';
    } else if (minValue == null && maxValue != null) {
      showTitle = '≤$maxValue';
    } else if (minValue != null && maxValue == null) {
      showTitle = '≥$minValue';
    }
    clearSelectedSpecialDataByKey(keyFilterPrice);
    if (showTitle != null) {
      Log.d('设置价格区间$showTitle');
      FilterSelectedItemData model = FilterSelectedItemData(
          key: keyFilterPrice,
          title: showTitle,
          minValue: minValue != null ? '$minValue' : null,
          maxValue: maxValue != null ? '$maxValue' : null);
      selectedItems.add(FilterSelectedItem(specialData: model));
    }
    notifyListeners();
  }

  /*
   更新渐变区间区间配置
   */
  void uploadFadePhaseConfig() {
    String name = '';
    this.tabs.forEach((element) {
      if (element.key == keyFilterFadePhase) {
        name = element.title;
      }
    });

    int? minValue = minFadePhase != null ? minFadePhase!.truncate() : null;
    int? maxValue = maxFadePhase != null ? maxFadePhase!.truncate() : null;

    // 验证区间有效性
    if (minValue != null && minValue > 100) {
      minValue = 100;
    }
    if (maxValue != null && maxValue > 100) {
      maxValue = 100;
    }
    String? showTitle;
    if (minValue != null && maxValue != null) {
      // 交换区间大小
      if (minValue > maxValue) {
        final temp = minValue;
        minValue = maxValue;
        maxValue = temp;
        minFadePhaseValueEditingController.text = '$minValue';
        maxFadePhaseValueEditingController.text = '$maxValue';
      }
      showTitle = '$name$minValue%-$maxValue%';
    } else if (minValue == null && maxValue != null) {
      showTitle = '$name≤$maxValue%';
    } else if (minValue != null && maxValue == null) {
      showTitle = '$name≥$minValue%';
    }
    clearSelectedSpecialDataByKey(keyFilterFadePhase);
    if (showTitle != null) {
      Log.d('渐变区间$showTitle');
      FilterSelectedItemData model = FilterSelectedItemData(
          key: keyFilterFadePhase,
          title: showTitle,
          minValue: minValue != null ? '$minValue' : null,
          maxValue: maxValue != null ? '$maxValue' : null);
      selectedItems.add(FilterSelectedItem(specialData: model));
      minFadePhaseValueEditingController.text = '${minValue ?? ''}';
      maxFadePhaseValueEditingController.text = '${maxValue ?? ''}';
    }
    notifyListeners();
  }

  /*
   更新磨损区间区间配置
   */
  void uploadExteriorConfig() {
    String name = '';
    this.tabs.forEach((element) {
      if (element.key == keyFilterExterior) {
        name = element.title;
      }
    });
    double? minValue = minExterior;
    double? maxValue = maxExterior;
    // 验证区间有效性
    if (minValue != null && minValue > 1.0) {
      minValue = 1.0;
    }
    if (maxValue != null && maxValue > 1.0) {
      maxValue = 1.0;
    }
    String? showTitle;
    if (minValue != null && maxValue != null) {
      // 交换区间大小
      if (minValue > maxValue) {
        final temp = minValue;
        minValue = maxValue;
        maxValue = temp;
        minExteriorValueEditingController.text = '$minValue';
        maxExteriorValueEditingController.text = '$maxValue';
      }
      showTitle = '$name$minValue-$maxValue';
    } else if (minValue == null && maxValue != null) {
      showTitle = '$name≤$maxValue';
    } else if (minValue != null && maxValue == null) {
      showTitle = '$name≥$minValue';
    }
    clearSelectedSpecialDataByKey(keyFilterExterior);
    if (showTitle != null) {
      Log.d('磨损区间$showTitle');
      FilterSelectedItemData model = FilterSelectedItemData(
          key: keyFilterExterior,
          title: showTitle,
          minValue: minValue != null ? '$minValue' : null,
          maxValue: maxValue != null ? '$maxValue' : null);
      selectedItems.add(FilterSelectedItem(specialData: model));
      minExteriorValueEditingController.text = '${minValue ?? ''}';
      maxExteriorValueEditingController.text = '${maxValue ?? ''}';
    }
    notifyListeners();
  }

  /// 通过固定筛选项同步款式信息
  void updatePhaseValueByFixedFilter(String value) {
    final list = itemFilterPhase?.list ?? [];
    GoodsFilterSectionItem? modelSelected;
    GoodsFilterSectionItem? modelSelectTarget;
    list.forEach((element) {
      if (element.selected == true) {
        modelSelected = element;
      }
      if (element.value == value) {
        modelSelectTarget = element;
      }
    });

    // 目标值有效
    if (modelSelectTarget != null) {
      // 选中的这个当前状态为未选中
      if (modelSelectTarget?.selected != true) {
        // 模拟点击，触发选中
        changeItemSelected(modelSelectTarget!);
      }
    }
    // 目标值无效（表示全部，需要清理当前已选中的）
    else if (modelSelected != null) {
      // 模拟点击，触发取消选中
      changeItemSelected(modelSelected!);
    }
  }

  /// 清理磨损区间信息
  void clearExteriorValue() {
    minExteriorValueEditingController.text = '';
    maxExteriorValueEditingController.text = '';
    uploadExteriorConfig();
  }

  /// 清理渐变区间信息
  void clearFadePhaseValue() {
    minFadePhaseValueEditingController.text = '';
    maxFadePhaseValueEditingController.text = '';
    uploadFadePhaseConfig();
  }

  /*
   更新选中的顶部Tab
   */
  void setTabIndex(int index) {
    if (tabIndex != index) {
      tabIndex = index;
      // 响应输入时，会触发滚动，进而设置TabIndex，随意这里不能直接结束输入
      // endEditing();
      notifyListeners();
    }
  }

  /*
   切换单个Section的展开状态
   */
  void changeSectionOpenState(GoodsFilterSectionClassItem model) {
    model.selected = model.selected == null ? true : !(model.selected!);
    endEditing();
    notifyListeners();
  }

  /*
   根据选项的value值进行选中（用于类型页顶部筛选）
   返回值，如果当前对象被成功选中，那么返回对应的value
   */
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
    // 处理普通内容
    if (itemModel.isSpecialData == false) {
      if (itemModel.commonData != null) {
        changeItemSelected(itemModel.commonData!);
      }
    }
    // 处理特殊内容
    else {
      // 清理特殊的输入框内容
      var key = itemModel.specialData?.key;
      if (key != null) {
        // 图案模板
        if (key == keyFilterPaintSeed) {
          paintSeedEditingController.text = '';
        }
        // 价格
        else if (key == keyFilterPrice) {
          minPriceEditingController.text = '';
          maxPriceEditingController.text = '';
        }
        // 磨损区间
        else if (key == keyFilterExterior) {
          minExteriorValueEditingController.text = '';
          maxExteriorValueEditingController.text = '';
        }
        // 渐变区间
        else if (key == keyFilterFadePhase) {
          minFadePhaseValueEditingController.text = '';
          maxFadePhaseValueEditingController.text = '';
        }
      }
      // 清理对应的Model
      selectedItems.remove(itemModel);
      notifyListeners();
      Log.d('针对特殊的选择内容，需要特殊处理，eg：清理输入框内容等');
    }
  }

  /*
   切换单个普通Item的选中状态
   */
  void changeItemSelected(GoodsFilterSectionItem model) {
    endEditing();
    if (model.selected == true &&
        model.singleSelect == true &&
        model.forbidManualCancel == true) {
      Log.d("单选默认不能取消选中");
      return;
    }
    model.selected = model.selected == null ? true : !(model.selected!);
    updateCommonSelectedItems(model);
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

  /*
   结束输入，让输入框失去焦点
   */
  Future<void> endEditing() async {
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

    // 清理分组高度
    widgetHeights.clear();

    // 更新全部的选中信息
    updateAllSelectedItems();

    notifyListeners();
  }

  /// 没有数据
  void hadEmptyData() {
    emptyData = true;
    notifyListeners();
  }

  Future<void> initData() async {
    final api = BaseNetWork.instance.openapi.getFilterApi();
    try {
      Response<PackListAppModelsSchemasSteamFilterFilterSummary> resp;

      if (initialMarketHashName != null) {
        // 物品在售详情页
        resp = await api.marketDetail(marketHashName: initialMarketHashName);
      } else {
        // 普通筛选器（全量），和物品单个分类筛选器
        resp = await api.getSteamFilter(
          type: initialValue,
          appId: defaultGameSelectStore.currentGame.id,
        );
      }

      if (resp.data != null && resp.data!.code == 0) {
        List<GoodsFilterSectionClass> filterList = [];
        // 解析顶层分类(横向菜单分类，可能包括多个纵向菜单分类)
        List<FilterSummary> data = resp.data!.data?.toList() ?? [];
        if (data.isEmpty) {
          hadEmptyData();
        } else {
          for (var itemSectionClass in data) {
            final key = itemSectionClass.key;
            final sectionClass = GoodsFilterSectionClass(
                title: itemSectionClass.name ?? '', key: key);
            List<GoodsFilterSectionClassItem> sectionClassList = [];

            /// 纵向的item详细名称
            final itemExplicitName =
                itemSectionClass.desc ?? itemSectionClass.name ?? '';
            // 判断特殊类型
            if (key == keyFilterPrice) {
              // 价格
              GoodsFilterSectionClassItem item =
                  GoodsFilterSectionClassItem(itemExplicitName, "");
              item.priceConfig = true;
              sectionClassList.add(item);
            } else if (key == keyFilterExterior) {
              // 磨损区间
              GoodsFilterSectionClassItem item =
                  GoodsFilterSectionClassItem(itemExplicitName, "");
              item.exteriorValueConfig = true;
              sectionClassList.add(item);
            } else if (key == keyFilterFadePhase) {
              // 渐变区间
              GoodsFilterSectionClassItem item =
                  GoodsFilterSectionClassItem(itemExplicitName, "");
              item.fadePhaseValueConfig = true;
              sectionClassList.add(item);
            } else if (key == keyFilterPaintSeed) {
              // 图案模板
              GoodsFilterSectionClassItem item =
                  GoodsFilterSectionClassItem(itemExplicitName, "");
              item.paintSpeedConfig = true;
              sectionClassList.add(item);
            } else {
              // 普通点击选择类型，还需要区分单选/多选、全部按钮、是否可以取消选中等多种逻辑
              // 已包含的进行处理，其他的不处理（需要匹配对应的字段）
              if (allFilterKeys.contains(key)) {
                // 默认展开(类型下的分类，款式)
                final defaultUnfold =
                    key == keyFilterType || key == keyFilterPhase;

                // 遍历纵向分类
                final list = itemSectionClass.list?.toList() ?? [];
                for (var itemSectionClassItem in list) {
                  GoodsFilterSectionClassItem itemVertical =
                      GoodsFilterSectionClassItem(
                          itemSectionClassItem.name ?? '',
                          itemSectionClassItem.value ?? '');
                  if (key == keyFilterPhase) {
                    itemFilterPhase = itemVertical;
                  }
                  itemVertical.selected = defaultUnfold;
                  List<GoodsFilterSectionItem> itemVerticalList = [];

                  // 遍历纵向分类的最终数据
                  bool isRelationData = false;
                  final subList = itemSectionClassItem.sub?.toList() ?? [];
                  for (var itemSectionItem in subList) {
                    final itemName = itemSectionItem.name;
                    final itemValue = itemSectionItem.value;
                    if (itemName != null && itemValue != null) {
                      GoodsFilterSectionItem itemSmall = GoodsFilterSectionItem(
                          title: itemName,
                          value: itemValue,
                          icon: itemSectionItem.icon ?? '');
                      // 判断是否是全部按钮
                      itemSmall.isALL = itemSectionItem.key == 'all';
                      if (itemSmall.isALL == true) {
                        itemSmall.privacyName = itemVertical.title;
                      }

                      itemVerticalList.add(itemSmall);

                      // value如果跟初始化的value相同，代表是关联数据，需要筛选出来(需要注意不要被后续判断的false覆盖)
                      isRelationData =
                          isRelationData || (itemValue == initialValue);
                    }
                  }

                  if (itemVerticalList.isNotEmpty) {
                    itemVertical.list = itemVerticalList;
                    sectionClassList.add(itemVertical);

                    if (isRelationData == true) {
                      relationItems.addAll(itemVerticalList);
                    }
                  }
                }
              } else {
                Log.d("此筛选类型无法处理：" + (key ?? ""));
              }
            }

            // 纵向分类里边有数据，才添加
            if (sectionClassList.isNotEmpty) {
              sectionClass.list = sectionClassList;
              filterList.add(sectionClass);

              // 区分是否是单选
              // Log.d('${itemSectionClass.name}、${itemSectionClass.type}');
              if (itemSectionClass.type == 'radio') {
                configListWithSingleSelect(sectionClass);
              }
            } else {
              Log.d('筛选项纵向分组没有数据');
            }
          }
          filterList.removeWhere(
              (element) => element.list == null || element.list!.isEmpty);

          initSuc = true;
          addSectionTabs(filterList);
        }
      }
    } catch (e) {
      Log.d(e);
    }
  }

  /*
  加载初始化数据
   */
  /*
  Future<void> _initData2() async {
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
        Log.e('筛选类型解析报错 $e');
      }

      // 遍历筛选器分类
      for (var classItem in filterList) {
        if (classItem.key == keyFilterPrice) {
          // 价格
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("价格区间（元）");
          item.priceConfig = true;
          classItem.list = [item];
        } else if (classItem.key == keyFilterExterior) {
          // 磨损区间
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("磨损区间");
          item.exteriorValueConfig = true;
          classItem.list = [item];
        } else if (classItem.key == keyFilterPaintSeed) {
          // 图案模板
          GoodsFilterSectionClassItem item =
              GoodsFilterSectionClassItem("图案模板");
          item.paintSpeedConfig = true;
          classItem.list = [item];
        } else if (classItem.key == keyFilterSticker) {
          // 印花
          configListWithSingleSelect(classItem);
        } else if (classItem.key == keyFilterPatch) {
          // 布章
          configListWithSingleSelect(classItem);
        } else if (classItem.key == keyFilterRename) {
          // 名称
          configListWithSingleSelect(classItem);
        } else if (classItem.key == keyFilterType) {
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
              if (initialValue != null && initialValue!.isNotEmpty) {
                final resultList = goodsFirstItem.list!
                    .where((element) => element.value == initialValue);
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
                      title: element.title,
                      icon: element.icon,
                      value: element.value);
                  if (sectionItem.title == "全部") {
                    sectionItem.privacyName = goodsFirstItem.title;
                  }
                  sectionItem.singleSelect = singleSelect;
                  if (singleSelect) {
                    sectionItem.forbidManualCancel = true;
                    sectionItem.defaultSelected =
                        sectionItem.value == initialValue;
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
      Log.d(e.toString());
    });
  }
*/

  /*
  初始化配置：将分组数据配置成单选配置
   */
  void configListWithSingleSelect(GoodsFilterSectionClass classItem) {
    // 只有在单选模式下才需要
    // 判断是否是分类详情页的武器筛选项
    // 筛选值有效，说明是分类详情页面的筛选项
    bool classifySpecialSelect = false;
    outerLoop:
    if (initialValue != null && initialValue!.isNotEmpty) {
      if (classItem.list != null) {
        for (var sectionClassItem in classItem.list!) {
          if (sectionClassItem.list != null) {
            for (var sectionItem in sectionClassItem.list!) {
              if (sectionItem.value == initialValue) {
                classifySpecialSelect = true;
                continue outerLoop;
              }
            }
          }
        }
      }
    }

    if (classItem.list != null) {
      for (var sectionClassItem in classItem.list!) {
        if (sectionClassItem.list != null) {
          for (var sectionItem in sectionClassItem.list!) {
            sectionItem.singleSelect = true;
            sectionItem.forbidManualCancel = classifySpecialSelect;
            sectionItem.defaultSelected = sectionItem.value == initialValue;
            sectionItem.selected = sectionItem.defaultSelected;
          }
        }
      }
    }
  }

  /*
  更新单个普通item的选中状态
   */
  void updateCommonSelectedItems(GoodsFilterSectionItem model) {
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
      if (model.isALL == true || model.singleSelect == true) {
        for (var classItem in tabs) {
          if (classItem.list != null) {
            for (var sectionItem in classItem.list!) {
              if (sectionItem.list != null &&
                  sectionItem.list!.contains(model)) {
                for (var item in sectionItem.list!) {
                  if (item != model && item.selected == true) {
                    item.selected = false;
                    clearCommonSelectedItem(item);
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
                  if (item.isALL == true && item.selected == true) {
                    item.selected = false;
                    clearCommonSelectedItem(item);
                  }
                }
              }
            }
          }
        }
      }
    } else {
      clearCommonSelectedItem(model);
    }
  }

  /*
  清理选择内容：根据特殊选择项的key
  key 筛选项的key
   */
  void clearSelectedSpecialDataByKey(String key) {
    for (var element in selectedItems) {
      if (element.isSpecialData && element.specialData?.key == key) {
        selectedItems.remove(element);
        break;
      }
    }
  }

  /*
  清理选择内容：删除某一个已选中的普通item数据
  item 真实的数据Model
   */
  void clearCommonSelectedItem(GoodsFilterSectionItem item) {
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
  // List<GoodsFilterSectionItem> getLastedSelectedItems() {
  //   List<GoodsFilterSectionItem> results = [];
  //   for (var classItem in tabs) {
  //     if (classItem.list != null) {
  //       for (var sectionItem in classItem.list!) {
  //         if (sectionItem.list != null) {
  //           for (var item in sectionItem.list!) {
  //             if (item.selected == true) {
  //               results.add(item);
  //             }
  //           }
  //         }
  //       }
  //     }
  //   }
  //   return results;
  // }

  // 获取最新的筛选请求参数
  Future<Map<String, dynamic>> getLastedRequestParameters() async {
    await endEditing();
    this.hadSelectedWeaponType.clear();
    Map<String, dynamic> resultObject = {};

    // 1、处理特殊选项
    for (var specialKey in specialKeys) {
      // 先赋值为null，防止没有此筛选项，需要通过null重置最终的筛选参数
      resultObject[specialKey] = null;
      for (var element in selectedItems) {
        if (element.isSpecialData) {
          if (element.specialData != null) {
            final specialData = element.specialData!;
            final key = specialData.key;
            if (key == specialKey) {
              resultObject[specialKey] = specialData;
              break;
            }
          }
        }
      }
    }

    // 2、处理普通选项
    for (var classItem in tabs) {
      // 分组内数据不为空，并且不是特殊处理项
      if (classItem.list != null && !specialKeys.contains(classItem.key)) {
        // 普通筛选结果
        List<String> filterItems = [];

        for (var sectionItem in classItem.list!) {
          if (sectionItem.list != null) {
            for (var item in sectionItem.list!) {
              if (item.selected == true && item.title.isNotEmpty) {
                filterItems.add(item.value);
                // 如果是武器，需要统计武器分类
                if (classItem.key == keyFilterType) {
                  hadSelectedWeaponType.add(sectionItem.value);
                }
              }
            }
          }
        }

        String filterItemStr = filterItems.join(',');
        // Log.d('筛选参数key：${classItem.key}');
        // 筛选项的key有效
        final itemKey = classItem.key;
        if (itemKey != null && classItem.key!.isNotEmpty) {
          // 选中的有筛选项
          if (filterItemStr.isNotEmpty) {
            resultObject[itemKey] = filterItemStr;
          }
          // 没有
          else {
            resultObject[itemKey] = null;
          }
        }

        // if (goodsSelectedAllItems.isNotEmpty && selectedAllKey.isNotEmpty) {
        //   String filterSelectedAllStr = goodsSelectedAllItems.join(',');
        //   if (filterSelectedAllStr.isNotEmpty) {
        //     resultObject[selectedAllKey] = filterSelectedAllStr;
        //   }
        // }
        // Log.d(classItem.key);
        // Log.d(filterItemStr);
      }
    }
    return resultObject;
  }
}
