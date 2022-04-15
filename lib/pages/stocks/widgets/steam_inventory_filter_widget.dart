import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_price_filter.dart';
import 'package:flutter/cupertino.dart';

class SteamInventoryFilterWidget extends StatelessWidget {
  /// 筛选器的值
  final int? value;
  const SteamInventoryFilterWidget({Key? key, this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (value == null) {
      return _buildDefaultText();
    }
    switch (value) {
      case 0:
        return _buildDefaultText();
      case 1:
        return const SteamInventoryPriceFilter();
      case 2:
        return const SteamInventoryPriceFilter(
          up: false,
        );
    }
    return const Text('UNKNOWN');
  }

  Widget _buildDefaultText() {
    return Text(
      S.current.filterSortDefault,
      style: const TextStyle(
        fontSize: 11,
        color: AppColors.color333,
      ),
    );
  }
}
