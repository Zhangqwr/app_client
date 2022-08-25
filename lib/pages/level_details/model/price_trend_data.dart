import 'package:cs2go_app/pages/level_details/widgets/price_trend_line_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:openapi/openapi.dart';
import 'package:cs2go_app/extensions/string.dart';

/// 历史走势Model
class PriceTrendData {
  final PriceTrendDaysType daysType;
  final List<ItemPriceHistory> priceData;

  // 货币符号
  String? localCurrency;

  // 底部标题
  final List<String> mineBottomTitles = [];
  final List<String> steamBottomTitles = [];

  // 左侧标题
  final List<String> mineLeftTitles = [];
  final List<String> steamLeftTitles = [];

  // 真实价格
  final List<double> minePrices = [];
  final List<double> steamPrices = [];
  bool showSteamPrice = false;

  final List<String> xxList = [];

  // 折线图Steam点位信息
  List<FlSpot> steamChartData = [];

  // 折线图CS2GO点位信息
  List<FlSpot> mineChartData = [];

  double get minY {
    // 纵向标题大于两个说明数据正常（不是只有一个值），纵向向下偏移半个单位
    return leftTitles.length > 2 ? 0.5 : 0;
  }

  double get maxX {
    final xValues = bottomTitles.length;
    double value = xValues - 1;
    if (value < 0) {
      value = 0;
    }
    return value;
  }

  double get maxY {
    final yValues = leftTitles.length;

    double result = yValues - 1;
    if (result == 1.0) {
      // 数据的值都相等(纵向扩充1.0个间距)
      result += 1.0;
    } else {
      // 正常数据(纵向扩充0.5个间距)
      result += 0.5;
    }

    return result;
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

  List<String> get realPrices {
    final result = showSteamPrice ? steamPrices : minePrices;
    return result
        .map((e) => "${localCurrency?.toCurrencySymbol()} ${e}")
        .toList();
  }

  PriceTrendData(this.daysType, this.priceData) {
    for (var i = 0; i < this.priceData.length; i++) {
      final realIndex = this.priceData.length - 1 - i;
      final element = this.priceData[realIndex];
      localCurrency = element.localCurrency ?? localCurrency;
      final steamPrice = element.steamPrice?.toDouble();
      // final double steamPrice = Random().nextInt(100).toDouble();
      final minePrice = element.minePrice?.toDouble();
      // double minePrice = Random().nextInt(100).toDouble();
      // 添加steam价格点位
      if (steamPrice != null) {
        steamChartData.add(FlSpot(i.toDouble(), steamPrice));
      }
      if (minePrice != null) {
        mineChartData.add(FlSpot(i.toDouble(), minePrice));
      }
      steamPrices.add(steamPrice ?? 0);
      minePrices.add(minePrice ?? 0);
      // 添加横向标题
      final bottomTitle = element.dateDes ?? '';
      mineBottomTitles.add("${bottomTitle}");
      steamBottomTitles.add("${bottomTitle}");
    }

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
  }

  /// 处理steam和本平台的价格数据
  /// prices 价格列表
  /// tmpChartData 点位信息
  /// tmpLeftTitles 纵向标题
  void handlePriceData({
    required List<double> prices,
    required List<FlSpot> tmpChartData,
    required List<String> tmpLeftTitles,
  }) {
    /// 纵向划分成多少份（2份，就是3条横线）
    final columnPieces = 2;
    if (prices.isNotEmpty) {
      List<double> tmpPrices = [];
      tmpPrices.addAll(prices);
      // 正序排列
      tmpPrices.sort();
      // 纵向最大值
      final maxValue = tmpPrices.last;
      final minValue = tmpPrices.first;

      if (maxValue == 0) {
        // 最大值都为0，界定为无数据
        tmpChartData.clear();
      } else if (minValue == maxValue) {
        // 数据无变化
        tmpLeftTitles.add('');
        tmpLeftTitles.add(
            '${localCurrency?.toCurrencySymbol()} ${maxValue.toStringAsFixed(2)}');

        // 处理对应的点位(转换成视图可以识别的)
        final realData = tmpChartData.map((e) {
          // 对应坐标系的Y轴坐标
          final yCoordinateValue = 1.0;
          return FlSpot(e.x, yCoordinateValue);
        }).toList();
        tmpChartData.clear();
        tmpChartData.addAll(realData);
      } else {
        // 正常数据
        // 每一份的标准量
        final standardValue = (maxValue - minValue) * 1.0 / columnPieces;
        // Y轴0对应的数值
        final yZeroValue = minValue - standardValue;
        // 处理纵向显示标题
        for (var i = 0; i <= columnPieces + 1; i++) {
          if (i == 0) {
            tmpLeftTitles.add('');
          } else {
            tmpLeftTitles.add(
                '${localCurrency?.toCurrencySymbol()} ${(yZeroValue + standardValue * i).toStringAsFixed(2)}'); // 纵坐标的0代表了比最小值小一个标准量的数值
          }
        }

        // 处理对应的点位(转换成视图可以识别的)
        final realData = tmpChartData.map((e) {
          // 对应坐标系的Y轴坐标
          final yCoordinateValue = (e.y - yZeroValue) / standardValue;
          return FlSpot(e.x, yCoordinateValue);
        }).toList();
        tmpChartData.clear();
        tmpChartData.addAll(realData);
      }
    }
  }
}
