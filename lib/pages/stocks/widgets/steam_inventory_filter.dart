import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:flutter/material.dart';

import '../../../generated/l10n.dart';

class _SteamInventoryFilterItem {
  final String label;
  final int value;

  _SteamInventoryFilterItem(this.label, this.value);
}

class SteamInventoryFilterItem extends StatelessWidget {
  final String label;
  final bool highlight;

  const SteamInventoryFilterItem({
    Key? key,
    required this.label,
    this.highlight = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Padding(
        padding: const EdgeInsets.only(
          left: Dimens.screenPadding,
          right: Dimens.screenPadding,
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: highlight ? AppColors.primaryYellow : AppColors.color333,
            ),
          ),
        ),
      ),
    );
  }
}

class SteamInventoryFilter extends StatelessWidget {
  const SteamInventoryFilter(
      {Key? key, required this.onChanged, required this.defaultValue})
      : super(key: key);
  final int defaultValue;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = List.from(
      [
        _SteamInventoryFilterItem(S.current.filterSortDefault, 0),
        _SteamInventoryFilterItem(S.current.filterSortPriceAscending, 1),
        _SteamInventoryFilterItem(S.current.filterSortPriceDescending, 2),
      ].map(
        (e) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: SteamInventoryFilterItem(
            label: e.label,
            highlight: defaultValue == e.value,
          ),
          onTap: () {
            onChanged(e.value);
          },
        ),
      ),
    );
    children.add(Gaps.vGap8);
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(
            4,
          ),
          bottomRight: Radius.circular(
            4,
          ),
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}
