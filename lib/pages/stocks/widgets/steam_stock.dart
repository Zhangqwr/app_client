import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class SteamStockData {
  /// 封面
  String get cover;

  /// 名称
  String get name;

  /// 磨损值
  double get used;
}

/// 用于显示steam库存饰品
class SteamStock extends StatelessWidget {
  /// 构建默认的 borderRadius
  static BorderRadius borderRadius() {
    return BorderRadius.all(Radius.circular(8));
  }

  final SteamStockData data;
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
          AspectRatio(
            aspectRatio: 16.0 / 9.0,
            child: Container(
              child: NetImage(
                fit: BoxFit.cover,
                url: data.cover,
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '磨损：',
                    )
                  ],
                ),
                Text(
                  data.name,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Color(0xFF14191E), fontSize: 12.0),
                ),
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
