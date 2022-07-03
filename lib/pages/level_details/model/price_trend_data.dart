import 'dart:math';

import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/pages/level_details/widgets/price_trend_line_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:openapi/openapi.dart';

class PriceTrendData {
  final PriceTrendDaysType daysType;
  final List<ItemPriceHistory> sevenDaysData;
  final List<String> mineBottomTitles = [];
  final List<String> mineLeftTitles = [];
  final List<String> steamBottomTitles = [];
  final List<String> steamLeftTitles = [];
  bool showSteamPrice = false;

  final List<String> xxList = [];

  // 折线图Steam点位信息
  List<FlSpot> steamChartData = [];

  // 折线图CS2GO点位信息
  List<FlSpot> mineChartData = [];

  int get maxX {
    return showSteamPrice ? steamBottomTitles.length : mineBottomTitles.length;
  }

  int get maxY {
    return showSteamPrice ? steamLeftTitles.length : mineLeftTitles.length;
  }

  List<String> get leftTitles {
    return showSteamPrice ? steamLeftTitles : mineLeftTitles;
  }

  List<String> get bottomTitles {
    return showSteamPrice ? steamBottomTitles : mineBottomTitles;
  }

  List<FlSpot> get spots {
    return showSteamPrice ? steamChartData : mineChartData;
  }

  PriceTrendData(this.daysType, this.sevenDaysData) {
    final List<double> minePrices = [];
    List<double> steamPrices = [];
    for (var i = 0; i < this.sevenDaysData.length; i++) {
      final element = this.sevenDaysData[i];
      final steamPrice = element.steamPrice?.toDouble() ?? 0;
      // final double steamPrice = Random().nextInt(100).toDouble();
      final minePrice = element.minePrice?.toDouble() ?? 0;
      // final double minePrice = Random().nextInt(100).toDouble();
      // 添加steam价格点位
      steamChartData.add(FlSpot(i.toDouble(), steamPrice));
      steamPrices.add(steamPrice);
      // 添加CS2GO价格点位
      mineChartData.add(FlSpot(i.toDouble(), minePrice));
      minePrices.add(minePrice);
      // 添加横向标题
      mineBottomTitles.add("${i}");
      steamBottomTitles.add("${i}");
    }
    print(steamPrices);
    print(minePrices);
    // 处理Steam数据
    handlePriceData(
        prices: steamPrices,
        tmpChartData: steamChartData,
        tmpLeftTitles: steamLeftTitles);
    // 处理自己的数据
    handlePriceData(
        prices: minePrices,
        tmpChartData: mineChartData,
        tmpLeftTitles: mineLeftTitles);
    // print("数据总量${this.sevenDaysData.length}");
    // print(steamLeftTitles);
    // steamChartData.forEach((element) {
    //   print("${element.x},${element.y}");
    // });
  }

  void handlePriceData({
    required List<double> prices,
    required List<FlSpot> tmpChartData,
    required List<String> tmpLeftTitles,
  }) {
    /// 纵向划分成多少份（几条横线）
    final columnDivision = 3;
    if (prices.isNotEmpty) {
      // 正序排列
      prices.sort();
      // 纵向最大值
      final maxValue = prices.last;
      // 最大值都为0，界定为无数据
      if (maxValue == 0) {
        tmpChartData.clear();
      } else {
        // 每一份的标准量
        final standardValue = maxValue * 1.0 / columnDivision;
        // 处理纵向显示标题
        tmpLeftTitles.add('${0}');
        [standardValue, standardValue * 2, maxValue].forEach((element) {
          tmpLeftTitles.add('${element.toStringAsFixed(2)}');
        });
        // 处理对应的点位(转换成视图可以识别的)
        final realData = tmpChartData.map((e) {
          return FlSpot(
              e.x, (e.y / standardValue).toStringAsFixed(2).toDoubleOr(0));
        }).toList();
        tmpChartData.clear();
        tmpChartData.addAll(realData);
      }
    }
  }
}
