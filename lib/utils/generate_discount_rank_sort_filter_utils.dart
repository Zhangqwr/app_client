import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/generated/l10n.dart';

/// 生成折扣榜单的排序选项
Future<List<GoodsFilterSort>> generateDiscountRankSortFilter() async {
  List<GoodsFilterSort> result = [];
  result.add(GoodsFilterSort(S.current.comparison + " Steam", 1));
  return result;
}
