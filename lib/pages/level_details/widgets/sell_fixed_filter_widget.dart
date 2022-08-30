import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/pages/level_details/model/selling_fixed_filter_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

class SellFixedFilterItem extends StatelessWidget {
  final String label;
  final bool highlight;

  const SellFixedFilterItem({
    Key? key,
    required this.label,
    this.highlight = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 24.customFit,
              color: highlight ? AppColors.primaryYellow : AppColors.color333,
            ),
          ),
        ),
      ),
    );
  }
}

/// 点击在售页固定筛选按钮，弹出的筛选列表
class SellFixedFilterWidget extends StatelessWidget {
  const SellFixedFilterWidget(
      {Key? key, required this.onChanged, required this.model})
      : super(key: key);
  final SellingFixedFilterModel model;
  final ValueChanged<SellingFixedFilterItemModel> onChanged;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = List.from(
      model.list.map(
        (e) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: SellFixedFilterItem(
            label: e.name,
            highlight: model.selectedValue?.value == e.value,
          ),
          onTap: () {
            onChanged(e);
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
