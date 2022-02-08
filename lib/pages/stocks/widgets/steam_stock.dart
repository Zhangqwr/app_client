import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/log_utils.dart';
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

  static double defaultRadius = 8.0;

  /// 构建默认的四角 borderRadius
  static BorderRadius allBorderRadius() {
    return BorderRadius.all(Radius.circular(defaultRadius));
  }

  /// 构建默认的顶部 borderRadius
  static BorderRadius topBorderRadius() {
    return BorderRadius.only(
      topLeft: Radius.circular(defaultRadius),
      topRight: Radius.circular(defaultRadius),
    );
  }

  const SteamStock({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      borderOnForeground: false,
      elevation: 4,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.transparent),
        borderRadius: SteamStock.allBorderRadius(),
      ),
      child: Column(
        children: [
          AccessoryCover(
            data: data.coverData,
            borderRadius: SteamStock.topBorderRadius(),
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
    Log.info('${widget.data.name} selected: $_selected');
    return GestureDetector(
      child: Stack(
        children: [
          SteamStock(
            data: widget.data,
          ),
          Positioned(
            top: 0,
            left: 0,
            bottom: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: SteamStock.allBorderRadius(),
                  border: _selected
                      ? Border.all(width: 1, color: AppColors.primaryYellow)
                      : null),
            ),
          )
        ],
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
