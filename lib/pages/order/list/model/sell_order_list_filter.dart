import 'order_list_filter.dart';

class SellOrderFilterAll implements OrderListFilter {
  @override
  String get name => "全部";

  @override
  int? get toServerStatus => null;
}
