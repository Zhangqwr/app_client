import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/level_details/model/price_trend_data.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

// 历史走势天数类型
enum PriceTrendDaysType {
  sevenDay,
  thirtyDay,
  sixtyDay,
}

/// 价格走势折线图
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

  /// 加载出错
  bool? loadError;

  List<Color> gradientColors = [
    const Color(0xff23b6e6),
    const Color(0xff02d39a),
  ];

  @override
  void initState() {
    super.initState();
    _daysType = widget.daysType;
    getPriceData();
  }

  @override
  void didUpdateWidget(covariant PriceTrendLineChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_daysType != widget.daysType) {
      _daysType = widget.daysType;
      loadError = false;
      getPriceData();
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
                right: Dimens.screenPadding, left: 5.0, top: 24, bottom: 12),
            child: mainWidget(),
          ),
        ),
      ],
    );
  }

  Widget mainWidget() {
    if (loadError == true) {
      return CustomGestureDetector(
        onTap: () {
          setState(() {
            loadError = false;
            getPriceData();
          });
        },
        child: Container(
          child: Center(child: Text(S.current.loadErrorClickRetry)),
        ),
      );
    }
    if (showData == null) {
      return Container(
        child: Center(child: Text(S.current.loadingWaitMoment)),
      );
    }
    final spots = showData?.spots ?? [];
    if (spots.isNotEmpty) {
      return LineChart(
        mainData(),
      );
    } else {
      return Center(child: Text(S.current.noData));
    }
  }

  // 底部标题
  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: AppColors.color333,
      fontWeight: FontWeight.bold,
      fontSize: 9,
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
    final leftTitles = showData?.leftTitles ?? [];
    final index = value.toInt();
    if (index < leftTitles.length) {
      String title = '';
      if (index == value) {
        title = leftTitles[index];
      }
      return SideTitleWidget(
        axisSide: meta.axisSide,
        space: 3.0,
        child: Text(title, style: style, textAlign: TextAlign.right),
      );
    } else {
      return Container();
    }
  }

  // 点击显示信息
  LineTouchData lineTouchData() {
    return LineTouchData(
        getTouchedSpotIndicator:
            (LineChartBarData barData, List<int> spotIndexes) {
          return spotIndexes.map((spotIndex) {
            return TouchedSpotIndicatorData(
              FlLine(color: Colors.transparent, strokeWidth: 0),
              FlDotData(
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                      radius: 2,
                      color: Colors.white,
                      strokeWidth: 1,
                      strokeColor: AppColors.primaryYellow);
                },
              ),
            );
          }).toList();
        },
        touchTooltipData: LineTouchTooltipData(
            tooltipBgColor: AppColors.grayBackground.withOpacity(0.6),
            tooltipPadding:
                const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
              return touchedBarSpots.map((barSpot) {
                final flSpot = barSpot;
                String showText = '';
                final pointX = flSpot.x.toInt();
                if (showData != null && pointX < showData!.realPrices.length) {
                  showText = '${showData!.realPrices[pointX]}';
                } else {
                  return null;
                }

                TextAlign textAlign = TextAlign.center;

                return LineTooltipItem(
                  showText,
                  const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                  textAlign: textAlign,
                );
              }).toList();
            }),
        touchCallback: (FlTouchEvent event, LineTouchResponse? lineTouch) {});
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
            color: AppColors.fromHex('#D8D8D8'),
            strokeWidth: 0.5,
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
            reservedSize: 60,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          left: BorderSide(color: AppColors.fromHex('#D8D8D8'), width: 0.5),
          bottom: BorderSide(color: AppColors.fromHex('#D8D8D8'), width: 0.5),
          top: BorderSide(color: Colors.transparent),
          right: BorderSide(color: Colors.transparent),
        ),
      ),
      minX: 0,
      maxX: showData?.maxX,
      minY: showData?.minY,
      // minY: 0,
      // maxY: 2.5,
      maxY: showData?.maxY,
      lineTouchData: lineTouchData(),
      lineBarsData: [
        LineChartBarData(
          spots: showData?.spots ?? [],
          isCurved: false,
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
    bool hadLoad = false;

    switch (parameterDaysType) {
      case PriceTrendDaysType.sevenDay:
        parameterDays = 7;
        hadLoad = sevenDaysData != null;
        break;
      case PriceTrendDaysType.thirtyDay:
        parameterDays = 30;
        hadLoad = thirtyDaysData != null;
        break;
      case PriceTrendDaysType.sixtyDay:
        parameterDays = 60;
        hadLoad = sixtyDaysData != null;
        break;
    }
    if (parameterDays == 0) {
      return;
    }
    if (hadLoad) {
      updateCurrentShowData();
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
      setState(() {
        loadError = true;
      });
    }
    return;
  }

  // 更新当前显示的数据
  void updateCurrentShowData() {
    if (mounted) {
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
}
