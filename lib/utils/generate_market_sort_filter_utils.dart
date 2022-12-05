import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';

// 代表商城首页求购Menu的Tag
int MarketHomeWantMenu = 1001;

/// 生成商城首页的排序选项
Future<List<GoodsFilterSort>> generateMarketHomeSortFilter() async {
  List<GoodsFilterSort> result = [];
  result.add(GoodsFilterSort(S.current.commonBtnTitleSell, 1));
  result.add(GoodsFilterSort(
      S.current.commonBtnTitleWant, MarketHomeWantMenu)); // 本地写死
  result.add(GoodsFilterSort(S.current.maximumDiscount, 7)); // 优惠最大
  result.add(GoodsFilterSort(S.current.filterSortPriceAscending, 2));
  result.add(GoodsFilterSort(S.current.filterSortPriceDescending, 3));
  // result.add(GoodsFilterSort(S.current.filterSortAbrasionAscending, 4));
  // result.add(GoodsFilterSort(S.current.filterSortAbrasionDescending, 5));
  return result;
}

/// 生成商城类型详情页的排序选项
Future<List<GoodsFilterSort>> generateMarketTypePageSortFilter() async {
  List<GoodsFilterSort> result = [];
  result.add(GoodsFilterSort(S.current.all, 0));
  result.add(GoodsFilterSort(S.current.filterSortPriceAscending, 2));
  result.add(GoodsFilterSort(S.current.filterSortPriceDescending, 3));
  return result;
}
