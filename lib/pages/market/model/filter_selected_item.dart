import 'package:cs2go_app/pages/market/model/filter_selected_item_data.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_section_item.dart';

class FilterSelectedItem {
  // 普通类型数据（通过点击选中的数据）
  GoodsFilterSectionItem? commonData;

  // 特殊类型数据（通过输入处理后的数据）
  FilterSelectedItemData? specialData;

  bool get isSpecialData {
    return specialData != null;
  }

  FilterSelectedItem({this.commonData, this.specialData}) {
    if (commonData == null && specialData == null) {
      throw Exception('初始化错误，必须设置一个有效值');
    }
  }
}
