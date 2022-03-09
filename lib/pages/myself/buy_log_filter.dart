import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/myself/buy_log.dart';
import 'package:flutter/material.dart';

// 默认的付款弹出框高度
const double defaultBuyLogFilterHeight = 450;

class BuyLogFilter extends StatefulWidget {
  const BuyLogFilter({
    Key? key,
    required this.currentSelectedFilterType,
    required this.onSelected,
  }) : super(key: key);

  // 当前选中的筛选类型
  final PurchaseRecordFilterType currentSelectedFilterType;

  // 点击选中回调
  final void Function(PurchaseRecordFilterType item) onSelected;

  @override
  _BuyLogFilter createState() => _BuyLogFilter();
}

class _BuyLogFilter extends State<BuyLogFilter> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: AppColors.fromHex('#000000', alpha: 0.5),
        ),
        Container(
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10))),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 0),
            shrinkWrap: true,
            children: [
              ...PurchaseRecordFilterType.values.map((e) {
                return GestureDetector(
                  onTap: () {
                    widget.onSelected(e);
                  },
                  child: Container(
                    child: Text(
                      PurchaseRecordFilterTypeStatus.getShowTitleValue(e),
                      style: TextStyle(
                        fontSize: 13,
                        color: e == widget.currentSelectedFilterType
                            ? AppColors.primaryYellow
                            : const Color(0xFF666666),
                      ),
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 11, horizontal: 16),
                  ),
                );
              }).toList(),
              Container(
                height: 5,
              )
            ],
          ),
        )
      ],
    );
  }
}
