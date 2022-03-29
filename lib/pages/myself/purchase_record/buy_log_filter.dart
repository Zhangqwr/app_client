import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:flutter/material.dart';

// 默认的付款弹出框高度
const double defaultBuyLogFilterHeight = 450;

class BuyLogFilter extends StatefulWidget {
  const BuyLogFilter({
    Key? key,
    required this.orderBySell,
    required this.lists,
    required this.currentSelectedFilterType,
    required this.onSelected,
  }) : super(key: key);

  // 是否是出售记录（否则是购买记录）
  final bool orderBySell;

  // 数据源
  final List<OrderStatusEnum> lists;

  // 当前选中的筛选类型
  final OrderStatusEnum currentSelectedFilterType;

  // 点击选中回调(为null时，仅代表收起)
  final void Function(OrderStatusEnum? item) onSelected;

  @override
  _BuyLogFilter createState() => _BuyLogFilter();
}

class _BuyLogFilter extends State<BuyLogFilter> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            widget.onSelected(null);
          },
          child: Container(
            color: AppColors.fromHex('#000000', alpha: 0.5),
          ),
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
              ...widget.lists.map((e) {
                return GestureDetector(
                  onTap: () {
                    widget.onSelected(e);
                  },
                  child: Container(
                    child: Text(
                      OrderStatusExtension.getFilterTitleByCode(
                          context, e, widget.orderBySell),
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
