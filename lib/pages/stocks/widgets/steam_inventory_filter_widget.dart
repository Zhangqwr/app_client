import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_price_filter.dart';
import 'package:flutter/cupertino.dart';

class SteamInventoryFilterWidget extends StatelessWidget {
  /// 筛选器的值
  final int? value;

  const SteamInventoryFilterWidget({Key? key, this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (value == null) {
      return const SteamInventoryPriceFilter();
    }
    switch (value) {
      case 0:
        return const SteamInventoryPriceFilter(
          up: null,
        );
      case 1:
        return const SteamInventoryPriceFilter(
          up: true,
        );
      case 2:
        return const SteamInventoryPriceFilter(
          up: false,
        );
    }
    return const Text('UNKNOWN');
  }
}
