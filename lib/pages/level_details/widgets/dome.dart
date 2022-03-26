import 'package:cs2go_app/extensions/num.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HistoricalTrend extends StatefulWidget {
  const HistoricalTrend({Key? key}) : super(key: key);

  @override
  _HistoricalTrendPage createState() => _HistoricalTrendPage();
}

class _HistoricalTrendPage extends State<HistoricalTrend> {
  List<Color> gradientColors = [
    const Color(0xFFFF0000),
    const Color(0xFFFFFFFF),
  ];

  bool showAvg = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.70,
          child: Container(
            decoration: const BoxDecoration(color: Color(0xff232d37)),
            child: Padding(
              padding: const EdgeInsets.only(
                  right: 18.0, left: 12.0, top: 24, bottom: 12),
              child: LineChart(mainData()),
            ),
          ),
        ),
      ],
    );
  }

  LineChartData mainData() {
    return LineChartData(

        /// 创建一个网格
        gridData: FlGridData(
          ///确定显示或隐藏所有水平线和垂直线。
          show: true,

          ///确定显示或隐藏所有垂直线。
          drawVerticalLine: true,

          ///确定显示或隐藏所有水平线。
          drawHorizontalLine: true,

          ///确定水平线之间的间隔，将其保留为空以自动计算。
          horizontalInterval: 1,

          ///确定垂直线之间的间隔，将其保留为空以自动计算。
          verticalInterval: 1,

          ///为您提供y值，并获取表示指定行的
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: const Color(0xff37434d),
              strokeWidth: 1,
            );
          },

          ///为您提供一个x值，并获取表示指定行的
          getDrawingVerticalLine: (value) {
            return FlLine(
              color: const Color(0xff37434d),
              strokeWidth: 1,
            );
          },
        ),

        /// 网格边款颜色
        ///它在你的图表周围画了4个边框
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.transparent, width: 1),
        ),

        /// 为某些区域添加高光颜色注释。
        // rangeAnnotations: RangeAnnotations(
        //   verticalRangeAnnotations: [
        //     VerticalRangeAnnotation(
        //       x1: 2,
        //       x2: 5,
        //       color: const Color(0xffD5DAE5),
        //     ),
        //     VerticalRangeAnnotation(
        //       x1: 8,
        //       x2: 9,
        //       color: const Color(0xffD5DAE5),
        //     ),
        //   ],
        //   horizontalRangeAnnotations: [
        //     HorizontalRangeAnnotation(
        //       y1: 2,
        //       y2: 3,
        //       color: const Color(0xffEEF3FE),
        //     ),
        //   ],
        // ),
        // 网格密度
        minX: 0,
        maxX: 11,
        minY: 0,
        maxY: 6,

        ///保存用于在[LineChart]中绘制每条线的数据
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 3),
              FlSpot(1, 3),
              FlSpot(2, 4),
              FlSpot(3, 3.1),
              FlSpot(4, 2.4),
              FlSpot(5, 3),
              FlSpot(6, 2),
              FlSpot(7, 4),
              FlSpot(8, 6),
              FlSpot(9, 4),
              FlSpot(10, 2),
            ],

            /// 是否显示折线
            show: true,

            ///确定绘制线的颜色，如果其中一种颜色适用于纯色，
            ///否则，它会在绘制线条时提供的颜色之间渐变。
            colors: gradientColors,

            ///确定渐变的起点，
            ///偏移量（0，0）表示顶部/左侧
            ///偏移量（1，1）表示底部/右侧。
            gradientFrom: const Offset(0, 0),

            ///确定渐变的终点，
            ///偏移量（0，0）表示顶部/左侧
            ///偏移量（1，1）表示底部/右侧。
            gradientTo: const Offset(1, 1),

            ///确定绘图线的厚度。
            barWidth: 1,

            ///如果是true，用曲线边缘绘制线，
            ///如果是false，用硬边画线。
            ///圆角和直线
            isCurved: true,

            ///如果[isCurved]为true，它将确定曲线边的平滑度。
            ///曲线的弯曲程度
            curveSmoothness: 0.3,

            ///当绘制具有高值变化的曲线时，防止超调。
            preventCurveOverShooting: true,

            ///确定线帽的样式。
            isStrokeCapRound: true,

            ///使用颜色或渐变填充线条下方的空间。
            ///0.3透明度
            belowBarData: BarAreaData(
              show: true,
              colors: gradientColors
                  .map(
                    (color) => color.withOpacity(0.3),
                  )
                  .toList(),

              ///如果启用渐变模式（如果有多种颜色）
              ///[gradientFrom]和[gradientTo]很重要，否则会被跳过。
              ///你可以决定梯度的起点和终点，
              ///值在0到1之间可用，
              ///偏移量（0，0）表示顶部/左侧
              ///偏移量（1，1）表示底部/右侧
              gradientFrom: const Offset(1, 0),
              gradientTo: const Offset(0, 1),

              ///如果提供了多个颜色，gradientColorStops将保持不变
              ///渐变的停止点。
              gradientColorStops: [10],

              ///保存用于从图表底部或顶部的每个点绘制直线的数据
              spotsLine: BarAreaSpotsLine(
                show: true,
                flLineStyle: FlLine(
                  /// 指示灯颜色
                  color: Colors.blue,

                  /// 指示灯厚度由定义，
                  strokeWidth: 1,

                  /// 指示灯虚线
                  dashArray: [10],
                ),
              ),

              /// Y轴截断高度（从下往上）
              cutOffY: 3,

              /// 是否Y轴截断高度
              applyCutOffY: false,
            ),

            ///使用颜色或渐变填充线条上方的空间。
            // aboveBarData: BarAreaData(
            //   show: true,
            //   colors: gradientColors
            //       .map(
            //         (color) => color.withOpacity(0.3),
            //       )
            //       .toList(),
            // ),

            ///负责将线上的[点]显示为圆形点。
            dotData: FlDotData(
              show: false,
            ),

            ///根据提供的索引显示指标
            // showingIndicators: [10, 3],

            ///分别确定虚线长度和间距，如果想要虚线，请填充它。
            // dashArray: [0, 0],

            ///在吧台后面投下阴影。
            shadow: const Shadow(
              color: Color.fromARGB(255, 63, 0, 88),
              offset: Offset.zero,
              blurRadius: 0.1,
            ),

            ///如果设置为true，则使用以步进折线图样式绘制图表。
            isStepLineChart: false,
          ),
        ],

        ///保存用于在图表两侧显示标题的数据（每个轴的标题值）。
        titlesData: FlTitlesData(
          show: true,
          rightTitles: SideTitles(showTitles: false),
          topTitles: SideTitles(showTitles: false),
          bottomTitles: SideTitles(
            /// 是否显示文字
            showTitles: true,

            /// 决定它们底部需要多少空间
            reservedSize: 15,

            /// 不知道有什么用
            interval: 1,

            /// 决定它们的文本样式
            getTextStyles: (context, value) => const TextStyle(
              color: Color(0xff68737d),
              fontSize: 13,
            ),

            /// 文字方向
            textAlign: TextAlign.left,

            /// 更改图形标题的旋转。
            rotateAngle: 0,

            /// 指定显示文本的方向
            textDirection: TextDirection.ltr,
            getTitles: (value) {
              switch (value.toInt()) {
                case 0:
                  return '12-08';
                case 1:
                  return '12-23';
                case 2:
                  return '01-07';
                case 3:
                  return '01-22';
                case 4:
                  return '02-06';
                case 5:
                  return '02-21';
                case 6:
                  return '03-07';
              }
              return '';
            },
            margin: 8,
          ),
          leftTitles: SideTitles(
            /// 是否显示文字
            showTitles: true,

            /// 决定它们底部需要多少空间
            // reservedSize: 40,

            /// 不知道有什么用
            interval: 1,

            /// 决定它们的文本样式
            getTextStyles: (context, value) => const TextStyle(
              color: Color(0xff68737d),
              fontSize: 13,
            ),

            /// 文字方向
            textAlign: TextAlign.center,

            /// 更改图形标题的旋转。
            rotateAngle: 0,

            /// 指定显示文本的方向
            textDirection: TextDirection.ltr,
            getTitles: (value) {
              switch (value.toInt()) {
                case 1:
                  return '0.3';
                case 2:
                  return '0.6';
                case 3:
                  return '0.9';
                case 4:
                  return '1.2';
              }
              return '';
            },
            margin: 8,
            reservedSize: 32,
            // checkToShowTitle:
          ),
        ),

        ///这个基本没用
        /// [LineChart]在所有东西的上方或下方绘制一些水平或垂直线
        // extraLinesData: ExtraLinesData(
        //   horizontalLines: [
        //     HorizontalLine(
        //       y: 0.2,
        //       strokeWidth: 2.9,
        //       dashArray: [10, 20],
        //       label: HorizontalLineLabel(
        //         padding: const EdgeInsets.only(left: 8.0),
        //         alignment: Alignment.center,
        //         show: true,
        //         style: TextStyle(
        //           fontSize: 20,
        //         ),
        //       ),
        //     )
        //   ],
        // )

        /// 中保存用于处理触摸事件和触摸响应的数据。
        lineTouchData: LineTouchData(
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
                  '2022-03-04 \n cs2go:${barSpot.y.toMoneyAsSymbol()}',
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
          getTouchedSpotIndicator:
              (LineChartBarData barData, List<int> spotIndexes) {
            return spotIndexes.map((spotIndex) {
              final spot = barData.spots[spotIndex];
              if (spot.x == 0 || spot.x == 6) {
                return null;
              }
              return TouchedSpotIndicatorData(
                ///
                FlLine(
                  /// 指示灯颜色
                  color: Colors.blue,

                  /// 指示灯厚度由定义，
                  strokeWidth: 1,

                  /// 指示灯虚线
                  dashArray: [10],
                ),
                FlDotData(
                  /// 是否显示指示灯上面的点
                  show: true,
                  getDotPainter: (spot, percent, barData, index) {
                    return FlDotCirclePainter(
                      radius: 3,
                      color: Colors.red,
                      strokeWidth: 4,
                      strokeColor: const Color(0xFFFFFFFF),
                    );
                  },
                ),
              );
            }).toList();
          },
        )

        ///这个基本没用
        ///保存有关填充条线下方或上方空间的数据，
        // betweenBarsData: [
        // BetweenBarsData(
        ///必须从中渲染区域的lineBarsData索引
        // fromIndex: 0,

        ///必须从中渲染区域的lineBarsData索引
        // toIndex: 0,

        ///如果只传递一种颜色，将使用纯色，
        ///或者，如果你通过一种以上的颜色，我们使用渐变模式来绘制。
        // colors: gradientColors,

        ///如果启用渐变模式（如果有多种颜色）
        ///你可以决定梯度的起点和终点，
        ///值在0到1之间可用，
        ///偏移量（0，0）表示顶部/左侧
        ///偏移量（1，1）表示底部/右侧
        // gradientFrom: Offset(0.4, 1),
        // gradientTo: Offset(0, 1),

        ///如果提供了多个颜色，gradientColorStops将保持不变
        ///渐变的停止点。
        // gradientColorStops: [0.4, 0.9],
        // ),
        // ],
        );
  }
}
