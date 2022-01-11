/*商城筛选页面，分组Model*/
import 'package:app_client/pages/market/model/filterItem.dart';

class FilterSectionItemModel {
  // 展示在TabBar上
  String? title;
  // 展示在分组列表上
  String? subTitle;
  // 已经展开选项
  bool selected = false;
  // 价格选项
  bool priceConfig = false;
  List<FilterItemModel>? lists;

  FilterSectionItemModel();
}