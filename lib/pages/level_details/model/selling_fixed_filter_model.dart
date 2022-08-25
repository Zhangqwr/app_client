/// 在售页在售列表固定筛选器子项
class SellingFixedFilterItemModel {
  /// 此筛选项的名称
  final String name;

  /// 此筛选项的名称(选中时在菜单按钮出展示的)
  final String? selectBtnShowName;

  /// 此筛选项对应的key
  final String value;

  /// 默认数据（选中时，在展示位置不高亮）
  bool? defaultData;

  /// 最小值（对应磨损度区间）
  String? minValue;

  /// 最大值（对应磨损度区间）
  String? maxValue;

  SellingFixedFilterItemModel({
    required this.name,
    required this.value,
    this.selectBtnShowName,
    this.defaultData,
    this.minValue,
    this.maxValue,
  });
}

/// 在售页在售列表固定筛选器单个分类
class SellingFixedFilterModel {
  /// 此筛选分类的名称
  final String name;

  /// 此筛选分类对应的key
  final String key;

  /// 选项列表
  final List<SellingFixedFilterItemModel> list;

  /// 当前选中的值
  SellingFixedFilterItemModel? selectedValue;

  SellingFixedFilterModel(this.name, this.key, this.list);

  /// 读取原始数据中的区间值
  void dealWithSectionValue() {
    list.forEach((element) {
      final valueList = element.value.split(r',');
      if (valueList.length == 2) {
        element.minValue = valueList[0];
        element.maxValue = valueList[1];
      }
    });
  }
}
