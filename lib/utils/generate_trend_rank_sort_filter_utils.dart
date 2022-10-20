import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/generated/l10n.dart';

/// 生成趋势排行的排序选项
Future<List<GoodsFilterSort>> generateTrendRankSortFilter() async {
  List<GoodsFilterSort> result = [];
  result.add(GoodsFilterSort(S.current.hotSales, 1));
  result.add(GoodsFilterSort(S.current.increaseRange, 2));
  result.add(GoodsFilterSort(S.current.decreaseRange, 3));
  return result;
}
