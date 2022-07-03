import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/level_details/model/price_trend_data.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

// 历史走势天数类型
enum PriceTrendDaysType {
  sevenDay,
  thirtyDay,
  sixtyDay,
}

class PriceTrendLineChart extends StatefulWidget {
  final String? marketHashName;
  final bool steamPrice;
  final PriceTrendDaysType daysType;

  const PriceTrendLineChart(
      {Key? key,
      required this.marketHashName,
      required this.steamPrice,
      required this.daysType})
      : super(key: key);

  @override
  _PriceTrendLineChartState createState() => _PriceTrendLineChartState();
}

class _PriceTrendLineChartState extends State<PriceTrendLineChart> {
  PriceTrendData? sevenDaysData;

  PriceTrendData? thirtyDaysData;

  PriceTrendData? sixtyDaysData;

  PriceTrendData? showData;

  late PriceTrendDaysType _daysType;

  List<Color> gradientColors = [
    const Color(0xff23b6e6),
    const Color(0xff02d39a),
  ];

  @override
  void initState() {
    super.initState();
    _daysType = widget.daysType;
    print("折线图创建");
    getPriceData();
  }

  @override
  void didUpdateWidget(covariant PriceTrendLineChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_daysType != widget.daysType) {
      _daysType = widget.daysType;
      getPriceData();
      print('历史走势页面刷新');
    }
  }

  @override
  Widget build(BuildContext context) {
    showData?.showSteamPrice = widget.steamPrice;
    return Stack(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.70,
          child: Padding(
            padding: const EdgeInsets.only(
                right: 18.0, left: 12.0, top: 24, bottom: 12),
            child: mainWidget(),
          ),
        ),
      ],
    );
  }

  Widget mainWidget() {
    if (showData == null) {
      return Container(
        child: Center(child: Text('加载中，请稍后')),
      );
    }
    final spots = showData?.spots ?? [];
    if (spots.isNotEmpty) {
      return LineChart(
        mainData(),
      );
    } else {
      return Center(child: Text("没有数据"));
    }
  }

  // 底部标题
  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff68737d),
      fontWeight: FontWeight.bold,
      fontSize: 16,
    );
    Widget text;
    final bottomTitles = showData?.bottomTitles ?? [];
    final index = value.toInt();
    if (index < bottomTitles.length) {
      text = Text(bottomTitles[index], style: style);
    } else {
      text = const Text('', style: style);
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 8.0,
      child: text,
    );
  }

  // 左侧标题
  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: AppColors.color333,
      fontWeight: FontWeight.bold,
      fontSize: 7,
    );
    String text;
    final leftTitles = showData?.leftTitles ?? [];
    final index = value.toInt();
    if (index < leftTitles.length) {
      return SideTitleWidget(
        axisSide: meta.axisSide,
        space: 8.0,
        child:
            Text(leftTitles[index], style: style, textAlign: TextAlign.right),
      );
    } else {
      return Container();
    }
  }

  // 主要内容
  LineChartData mainData() {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 1,
        verticalInterval: 1,
        // 横向网格
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: const Color(0xff37434d),
            strokeWidth: 1,
          );
        },
        // 纵向网格
        getDrawingVerticalLine: (value) {
          return FlLine(
            color: const Color(0xff37434d),
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 42,
          ),
        ),
      ),
      borderData: FlBorderData(
          show: true,
          border: Border.all(color: const Color(0xff37434d), width: 1)),
      minX: 0,
      // maxX: (showData?.maxX ?? 0).toDouble(),
      minY: 0,
      // maxY: 2.5,
      // maxY: (showData?.maxY ?? 0).toDouble(),
      lineBarsData: [
        LineChartBarData(
          spots: showData?.spots ?? [],
          isCurved: true,
          gradient: LinearGradient(
            colors: [AppColors.primaryYellow, AppColors.primaryYellow],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                AppColors.primaryYellow.withOpacity(0.8),
                AppColors.primaryYellow.withOpacity(0.0)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }

// 获取价格信息
  Future<void> getPriceData() async {
    final parameterHashName = widget.marketHashName;
    final parameterDaysType = _daysType;
    var parameterDays = 0;

    switch (parameterDaysType) {
      case PriceTrendDaysType.sevenDay:
        parameterDays = 7;
        break;
      case PriceTrendDaysType.thirtyDay:
        parameterDays = 30;
        break;
      case PriceTrendDaysType.sixtyDay:
        parameterDays = 60;
        break;
    }
    if (parameterDays == 0) {
      return;
    }
    try {
      final api = BaseNetWork.instance.openapi.getMarketApi();
      final resp = await api.priceHistory(
          marketHashName: parameterHashName, days: parameterDays);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final result = resp.data!.data?.toList() ?? [];
        if (parameterHashName == widget.marketHashName) {
          switch (parameterDaysType) {
            case PriceTrendDaysType.sevenDay:
              sevenDaysData = PriceTrendData(parameterDaysType, result);
              break;
            case PriceTrendDaysType.thirtyDay:
              thirtyDaysData = PriceTrendData(parameterDaysType, result);
              break;
            case PriceTrendDaysType.sixtyDay:
              sixtyDaysData = PriceTrendData(parameterDaysType, result);
              break;
          }
          updateCurrentShowData();
        }
        return;
      }
    } catch (e) {
      Log.d(e);
    }
    return;
  }

  // 更新当前显示的数据
  void updateCurrentShowData() {
    setState(() {
      switch (_daysType) {
        case PriceTrendDaysType.sevenDay:
          showData = sevenDaysData ?? showData;
          break;
        case PriceTrendDaysType.thirtyDay:
          showData = thirtyDaysData ?? showData;
          break;
        case PriceTrendDaysType.sixtyDay:
          showData = sixtyDaysData ?? showData;
          break;
      }
    });
  }
}
