import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/level_details/widgets/moreOptions.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend_line_chart.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend_segmented_control.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend_select_days.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:popover/popover.dart';

/// 价格走势子页面
class PriceTrend extends StatefulWidget {
  const PriceTrend({Key? key, required this.marketHashName}) : super(key: key);
  final String? marketHashName;

  @override
  _PriceTrendState createState() => _PriceTrendState();
}

class _PriceTrendState extends State<PriceTrend> {
  String? _marketHashName;
  GlobalKey _lineChartKey = GlobalKey();
  final Alignment start = Alignment.bottomLeft;
  final Alignment end = Alignment.bottomRight;
  bool steamPrice = false;
  PriceTrendDaysType days = PriceTrendDaysType.sevenDay;

  final ThemeData selectedTheme = ThemeData(
      primaryColor: Colors.green,
      textTheme: TextTheme(
          headline1: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.normal)));
  final ThemeData normalTheme = ThemeData(
      primaryColor: Colors.orange,
      textTheme: TextTheme(
          headline1: TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.normal)));

  ThemeData? menuLeftTitleTheme;
  ThemeData? menuRightTitleTheme;

  Alignment? _alignment;

  @override
  void initState() {
    super.initState();

    _marketHashName = widget.marketHashName;
    _alignment = start;
    menuLeftTitleTheme = selectedTheme;
    menuRightTitleTheme = normalTheme;
  }

  @override
  void didUpdateWidget(covariant PriceTrend oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_marketHashName != widget.marketHashName) {
      _marketHashName = widget.marketHashName;
      _lineChartKey = GlobalKey();
      print('历史走势页面刷新');
    }
  }

  /// 价格渠道切换回调
  void priceChannelChangeBack(bool selectedRight) {
    setState(() {
      steamPrice = selectedRight;
    });
  }

  /// 价格时间段切换回调
  void priceDaysChangeBack(PriceTrendDaysType selectDays) {
    setState(() {
      days = selectDays;
    });
  }

  @override
  Widget build(BuildContext context) {
    print("历史走势页面重建");
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            height: 50,
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PriceTrendSegmentedControl(
                        changeBack: priceChannelChangeBack)
                  ],
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 60,
                  child: PriceTrendSelectDays(
                    selectDays: days,
                    changeBack: priceDaysChangeBack,
                  ),
                )
              ],
            ),
          ),
          Expanded(
              flex: 1,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  PriceTrendLineChart(
                    key: _lineChartKey,
                    marketHashName: widget.marketHashName,
                    steamPrice: steamPrice,
                    daysType: days,
                  ),
                ],
              ))
        ],
      ),
    );
  }
}
