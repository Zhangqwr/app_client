import 'package:cs2go_app/pages/level_details/widgets/data_loader.dart';
import 'package:cs2go_app/pages/level_details/widgets/datum.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StockChartExample extends StatefulWidget {
  const StockChartExample({Key? key}) : super(key: key);
  @override
  _StockChartExampleState createState() => _StockChartExampleState();
}

class _StockChartExampleState extends State<StockChartExample> {
  final List<Color> _gradientColors = [
    const Color(0xFFFF0000),
    // const Color(0xFFFFFFFF),
  ];
  final int _divider = 10;

  /// 左侧显示几项
  final int _leftLabelsCount = 5;

  List<FlSpot> _values = const [];

  double _minX = 0;
  double _maxX = 0;
  double _minY = 0;
  double _maxY = 0;
  double _leftTitlesInterval = 0;

  @override
  void initState() {
    super.initState();
    _prepareStockData();
  }

  void _prepareStockData() async {
    final List<Datum> data = await loadStockData();

    double minY = double.maxFinite;
    double maxY = double.minPositive;

    _values = data.map((datum) {
      if (minY > datum.close) minY = datum.close;
      if (maxY < datum.close) maxY = datum.close;
      return FlSpot(
        datum.date.millisecondsSinceEpoch.toDouble(),
        datum.close,
      );
    }).toList();

    _minX = _values.first.x;
    _maxX = _values.last.x;
    _minY = (minY / _divider).floorToDouble() * _divider;
    _maxY = (maxY / _divider).ceilToDouble() * _divider;
    _leftTitlesInterval =
        ((_maxY - _minY) / (_leftLabelsCount - 1)).floorToDouble();

    setState(() {});
  }

  LineChartData _mainData() {
    return LineChartData(
      borderData: FlBorderData(
        border: Border.all(color: Colors.white12, width: 1),
      ),
      gridData: _gridData(),
      titlesData: FlTitlesData(
        rightTitles: SideTitles(showTitles: false),
        topTitles: SideTitles(showTitles: false),
        bottomTitles: _bottomTitles(),
        leftTitles: _leftTitles(),
      ),
      minX: _minX - 5,
      maxX: _maxX - 5,
      minY: _minY,
      maxY: _maxY,

      lineBarsData: [_lineBarData()],

      /// 中保存用于处理触摸事件和触摸响应的数据。
      lineTouchData: _lineTouchData(),
    );
  }

  LineChartBarData _lineBarData() {
    return LineChartBarData(
      spots: _values,
      colors: _gradientColors,
      colorStops: const [0.25, 0.5, 0.75],
      gradientFrom: const Offset(0.5, 0),
      gradientTo: const Offset(0.5, 1),
      barWidth: 1,
      isStrokeCapRound: true,
      dotData: FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        colors: _gradientColors.map((color) => color.withOpacity(0.3)).toList(),
        gradientColorStops: const [0.25, 0.5, 0.75],
        gradientFrom: const Offset(0.5, 0),
        gradientTo: const Offset(0.5, 1),
      ),
    );
  }

  LineTouchData _lineTouchData() {
    return LineTouchData(
      /// 用于在点上方提示弹出窗口的表示数据。
      touchTooltipData: LineTouchTooltipData(
        ///提示弹出窗口的Padding距离
        tooltipPadding: const EdgeInsets.only(
          left: 5,
          right: 5,
          top: 7,
          bottom: 7,
        ),

        ///提示弹出窗口的背景颜色
        tooltipBgColor: const Color(0xFFFFFFFF),

        ///提示弹出窗口的内容
        getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
          return touchedBarSpots.map((barSpot) {
            return LineTooltipItem(
              '2022-03-04 \n cs2go:￥${barSpot.y}',
              const TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            );
          }).toList();
        },

        ///如果发生溢出，则强制工具提示在图表内水平移动。
        fitInsideHorizontally: true,

        ///如果发生溢出，则强制工具提示在图表内垂直移动。
        fitInsideVertically: true,

        ///强制工具提示容器位于行的顶部，默认为“false”
        showOnTopOfTheChartBoxArea: false,

        ///控制工具提示的旋转。
        rotateAngle: 0,
      ),

      ///配置触摸指示灯的外观。(垂直线)
      // getTouchedSpotIndicator:
      //     (LineChartBarData barData, List<int> spotIndexes) {
      //   return spotIndexes.map((spotIndex) {
      //     final spot = barData.spots[spotIndex];
      //     if (spot.x == 0 || spot.x == 6) {
      //       return null;
      //     }
      //     return TouchedSpotIndicatorData(
      //       ///
      //       FlLine(
      //         /// 指示灯颜色
      //         color: Colors.blue,

      //         /// 指示灯厚度由定义，
      //         strokeWidth: 1,

      //         /// 指示灯虚线
      //         dashArray: [0],
      //       ),
      //       FlDotData(
      //         /// 是否显示指示灯上面的点
      //         show: true,
      //         getDotPainter: (spot, percent, barData, index) {
      //           return FlDotCirclePainter(
      //             radius: 3,
      //             color: Colors.red,
      //             strokeWidth: 4,
      //             strokeColor: const Color(0xFFFFFFFF),
      //           );
      //         },
      //       ),
      //     );
      //   }).toList();
      // },
    );
  }

  SideTitles _leftTitles() {
    return SideTitles(
      showTitles: true,

      /// 决定它们的文本样式
      getTextStyles: (context, value) => const TextStyle(
        color: Color(0xff68737d),
        fontSize: 13,
      ),
      getTitles: (value) {
        return NumberFormat.compactCurrency(symbol: '').format(value);
      },

      reservedSize: 28,
      margin: 12,
      interval: _leftTitlesInterval,
    );
  }

  SideTitles _bottomTitles() {
    return SideTitles(
      showTitles: true,

      /// 决定它们的文本样式
      getTextStyles: (context, value) => const TextStyle(
        color: Color(0xff68737d),
        fontSize: 13,
      ),
      getTitles: (value) {
        final DateTime date =
            DateTime.fromMillisecondsSinceEpoch(value.toInt());
        return DateFormat.MMM().format(date);
      },
      margin: 8,
      interval: (_maxX - _minX) / 6,
    );
  }

  FlGridData _gridData() {
    return FlGridData(
      ///确定显示或隐藏所有水平线和垂直线。
      show: true,

      ///确定显示或隐藏所有垂直线。
      drawVerticalLine: false,

      ///确定显示或隐藏所有水平线。
      drawHorizontalLine: true,

      ///确定水平线之间的间隔，将其保留为空以自动计算。
      // horizontalInterval: 1,

      ///确定垂直线之间的间隔，将其保留为空以自动计算。
      // verticalInterval: 1,

      ///为您提供y值，并获取表示指定行的
      // getDrawingHorizontalLine: (value) {
      //   return FlLine(
      //     color: const Color(0xff37434d),
      //     strokeWidth: 1,
      //   );
      // },

      ///为您提供一个x值，并获取表示指定行的
      getDrawingVerticalLine: (value) {
        return FlLine(
          color: const Color(0xff37434d),
          strokeWidth: 1,

          /// 指示灯虚线
          dashArray: [0],
        );
      },
      // checkToShowHorizontalLine: (value) {
      //   return (value - _minY) % _leftTitlesInterval == 1;
      // },
    );
  }

  @override
  Widget build(BuildContext context) {
    // return Stack(
    //   children: <Widget>[
    //     AspectRatio(
    //       aspectRatio: 1.70,
    //       child: Container(
    //         // decoration: const BoxDecoration(color: Color(0xff232d37)),
    //         child: Padding(
    //           padding: const EdgeInsets.only(
    //               right: 18.0, left: 12.0, top: 24, bottom: 12),
    //           child: _values.isEmpty
    //               ? const Placeholder()
    //               : LineChart(_mainData()),
    //         ),
    //       ),
    //     ),
    //   ],
    // );
    return AspectRatio(
      aspectRatio: 1.70,
      child: Container(
        // decoration: const BoxDecoration(color: Color(0xff232d37)),
        child: Padding(
          padding: const EdgeInsets.only(
              right: 18.0, left: 12.0, top: 24, bottom: 12),
          child: _values.isEmpty ? const Placeholder() : LineChart(_mainData()),
        ),
      ),
    );
  }
}
