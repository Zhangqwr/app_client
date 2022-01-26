import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class SteamStockData {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// 名称
  String get name;

  /// 售卖价格
  double get price;

  /// 磨损值
  double get abrasion;
}

/// 用于显示steam库存饰品
class SteamStock extends StatelessWidget with AccessoryBuilder {
  final SteamStockData data;

  /// 构建默认的 borderRadius
  static BorderRadius borderRadius() {
    return BorderRadius.all(Radius.circular(8));
  }

  const SteamStock({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius(),
      ),
      child: Column(
        children: [
          AccessoryCover(
            data: data.coverData,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8), topRight: Radius.circular(8)),
          ),
          Padding(
            padding: EdgeInsets.all(Dimens.gap_dp15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AccessoryAbrasion(
                  value: data.abrasion,
                  enableText: true,
                ),
                buildNameText(text: data.name),
                buildBoldPriceText(text: '￥' + data.price.toStringAsFixed(2))
              ],
            ),
          )
        ],
      ),
    );
  }
}

typedef SteamStockSelectableAction = Function(bool value);

class SteamStockSelectable extends StatefulWidget {
  final SteamStockData data;
  final bool initValue;
  final SteamStockSelectableAction? onValueChange;

  const SteamStockSelectable({
    Key? key,
    required this.data,
    this.onValueChange,
    this.initValue = false,
  }) : super(key: key);

  @override
  _SteamStockSelectableState createState() => _SteamStockSelectableState();
}

class _SteamStockSelectableState extends State<SteamStockSelectable> {
  late bool _selected = widget.initValue;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
            borderRadius: SteamStock.borderRadius(),
            border: _selected
                ? Border.all(width: 1, color: Color(0xFFFFBB34))
                : null),
        child: SteamStock(
          data: widget.data,
        ),
      ),
      onTap: () {
        final value = !_selected;
        if (widget.onValueChange != null) {
          widget.onValueChange!(value);
        }
        setState(() {
          _selected = value;
        });
      },
    );
  }
}
