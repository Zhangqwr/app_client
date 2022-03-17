class FilterSelectedItemData {
  // 筛选项的类型key（用于后台筛选接口字段）
  String? key;

  // 显示的标题
  String? title;

  // 真实上传给后台的内容
  String? value;

  // 真实上传给后台的内容（最小值，用于各种区间）
  String? minValue;
  // 真实上传给后台的内容（最大值，用于各种区间）
  String? maxValue;

  FilterSelectedItemData(
      {this.key, this.title, this.value, this.minValue, this.maxValue});
}
