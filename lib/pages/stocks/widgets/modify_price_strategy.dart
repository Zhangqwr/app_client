import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/stocks/price_strategy/default_price_strategy.dart';
import 'package:cs2go_app/pages/stocks/price_strategy/lowest_price_strategy.dart';
import 'package:cs2go_app/pages/stocks/price_strategy/price_strategy.dart';
import 'package:cs2go_app/pages/stocks/price_strategy/steam_price_strategy.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/button/button.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_header_indicator.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

final ranges = [0.49, 0.69, 0.78, 0.9, 1.0];
final colors = [
  AppColors.fromHex("#FF6B10"),
  AppColors.fromHex("#EAA04C"),
  AppColors.fromHex("#30AF50"),
  AppColors.fromHex("#F43040"),
  AppColors.fromHex("#D40011"),
];
final tips = [
  S.current.fastestSellPrice,
  S.current.fasterSellPrice,
  S.current.normalSellPrice,
  S.current.slowerSellPrice,
  S.current.slowestSellPrice,
];

Color _colorOfValue(double value) {
  final index = ranges.indexWhere((element) => element >= value);
  Log.d("value: $value => index: $index");
  return colors[index];
}

String _tipOfValue(double value) {
  final index = ranges.indexWhere((element) => element >= value);
  return tips[index];
}

typedef PriceStrategyChanged = Function(PriceStrategy strategy);

/// 改价选择价格策略
class ModifyPriceStrategy extends StatefulWidget {
  const ModifyPriceStrategy({
    Key? key,
    required this.onCancel,
    required this.onStrategyChange,
  }) : super(key: key);
  final VoidCallback onCancel;
  final PriceStrategyChanged onStrategyChange;
  @override
  State<ModifyPriceStrategy> createState() => _ModifyPriceStrategyState();
}

class _ModifyPriceStrategyState extends State<ModifyPriceStrategy>
    with TickerProviderStateMixin {
  late final TabController tabController = TabController(length: 2, vsync: this)
    ..addListener(() {
      setState(() {});
    });

  var _steamPercent = 70.0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(6.0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            offset: Offset(-3.0, -3.0), //阴影y轴偏移量
            blurRadius: 10, //阴影模糊程度
            spreadRadius: 0, //阴影扩散程度
          )
        ],
      ),
      child: Column(
        children: [
          CustomTabBar(
            padding: EdgeInsets.zero,
            indicator: const CustomHeaderUnderlineTabIndicator(
              insets: EdgeInsets.only(bottom: 1),
              indicatorWidth: 30,
            ),
            labelPadding: const EdgeInsets.symmetric(horizontal: 15),
            labelColor: AppColors.color333,
            labelStyle:
                TextStyle(fontSize: 28.customFit, fontWeight: FontWeight.bold),
            unselectedLabelColor: AppColors.color666,
            unselectedLabelStyle: TextStyle(fontSize: 26.customFit),
            isScrollable: true,
            controller: tabController,
            tabs: [
              Tab(
                text: S.current.recommendPrice,
              ),
              Tab(
                text: S.current.steamPrice,
              ),
            ],
          ),
          const Divider(
            height: 1,
          ),
          AnimatedContainer(
            height: tabController.index == 0 ? 78 : 113,
            duration: Duration(milliseconds: 250),
            child: TabBarView(
              controller: tabController,
              children: [
                _buildSystemPriceWidget(),
                _buildSteamPriceWidget(),
              ],
            ),
          ),
          SafeAreaBar(children: [
            const Divider(
              height: 1,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
              child: SizedBox(
                height: Dimens.toolbarHeight,
                child: Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: AppButton.negative(
                        height: 37,
                        alignment: Alignment.center,
                        text: S.current.close,
                        onPressed: widget.onCancel,
                      ),
                    ),
                    Gaps.hGap10,
                    Flexible(
                      flex: 3,
                      child: AppButton.positive(
                        height: 37,
                        alignment: Alignment.center,
                        text: S.current.commonBtnTitleSure,
                        onPressed: widget.onCancel,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ])
        ],
      ),
    );
  }

  Widget _buildSystemPriceWidget() {
    return Center(
      child: SizedBox(
        height: 38,
        child: Row(
          children: [
            Gaps.hGap15,
            Flexible(
              flex: 1,
              child: AppButton.negative(
                alignment: Alignment.center,
                text: S.current.lowestPrice,
                onPressed: () {
                  widget.onStrategyChange(LowestPriceStrategy());
                },
              ),
            ),
            Gaps.hGap10,
            Flexible(
              flex: 1,
              child: AppButton.negative(
                alignment: Alignment.center,
                text: S.current.oneKeyFixPrice,
                onPressed: () {
                  widget.onStrategyChange(DefaultPriceStrategy());
                },
              ),
            ),
            Gaps.hGap10,
            Flexible(
              flex: 1,
              child: AppButton.negative(
                alignment: Alignment.center,
                text: S.current.steamOriginPrice,
                onPressed: () {
                  widget.onStrategyChange(SteamPriceStrategy(ration: 1));
                },
              ),
            ),
            Gaps.hGap15,
          ],
        ),
      ),
    );
  }

  Widget _buildSteamPriceWidget() {
    final min = 10.0;
    final max = 100.0;
    final interval = (max - min) / 9;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(_tipOfValue(_steamPercent / 100)),
        SfSliderTheme(
          data: SfSliderThemeData(
              overlayColor: Colors.transparent,
              overlayRadius: 15,
              activeTrackHeight: 2,
              inactiveTrackHeight: 2),
          child: SfSlider(
            min: min,
            max: max,
            value: _steamPercent,
            showLabels: false,
            showTicks: false,
            enableTooltip: true,
            stepSize: 1,
            interval: interval,
            showDividers: true,
            dividerShape: _DividerShape(),
            trackShape: _SfTrackShape(min, max),
            thumbShape: _SfThumbShape(min, max),
            tooltipTextFormatterCallback:
                (dynamic actualLabel, String formattedText) {
              return "$formattedText%";
            },
            onChanged: (dynamic value) {
              setState(() {
                setState(() {
                  _steamPercent = value as double;
                });
                widget.onStrategyChange(
                    SteamPriceStrategy(ration: _steamPercent / 100));
              });
            },
          ),
        ),
      ],
    );
  }
}

class _SfTrackShape extends SfTrackShape {
  _SfTrackShape(dynamic min, dynamic max) {
    this.min = (min.runtimeType == DateTime
        ? min.millisecondsSinceEpoch.toDouble()
        : min) as double;
    this.max = (max.runtimeType == DateTime
        ? max.millisecondsSinceEpoch.toDouble()
        : max) as double;
  }

  late double min;
  late double max;

  @override
  void paint(PaintingContext context, Offset offset, Offset? thumbCenter,
      Offset? startThumbCenter, Offset? endThumbCenter,
      {required RenderBox parentBox,
      required SfSliderThemeData themeData,
      SfRangeValues? currentValues,
      dynamic currentValue,
      required Animation<double> enableAnimation,
      required Paint? inactivePaint,
      required Paint? activePaint,
      required TextDirection textDirection}) {
    final Rect trackRect = getPreferredRect(parentBox, themeData, offset);
    final double actualValue = (currentValue.runtimeType == DateTime
        ? currentValue.millisecondsSinceEpoch.toDouble()
        : currentValue) as double;
    final Paint trackPaint = Paint();

    // bg
    trackPaint.color = AppColors.colorE7;
    context.canvas.drawRect(trackRect, trackPaint);

    // double left = thumbCenter!.dx;
    // for (var i = 0; i < colors.length; ++i) {
    //   final range = ranges[i];
    //   final color = colors[i];
    //   trackPaint.color = color;
    //   final trackIntermediatePos =
    //       _getTrackIntermediatePosition(trackRect, range * 100);
    //   final Rect lowVolumeRectWithLessOpacity = Rect.fromLTRB(
    //       left, trackRect.top, trackIntermediatePos, trackRect.bottom);
    //   context.canvas.drawRect(lowVolumeRectWithLessOpacity, trackPaint);
    //   left = trackIntermediatePos;
    // }

    Log.d("current: $currentValue");
    final color = _colorOfValue(actualValue / 100);
    // low volume track.
    trackPaint.color = color;
    final Rect lowVolumeRect = Rect.fromLTRB(
        trackRect.left, trackRect.top, thumbCenter!.dx, trackRect.bottom);
    context.canvas.drawRect(lowVolumeRect, trackPaint);
  }

  // double _getTrackIntermediatePosition(Rect trackRect, double percent) {
  //   final double actualValue = ((percent * (max - min)) + min) / 100;
  //   return (((actualValue - min) / (max - min)) * trackRect.width) +
  //       trackRect.left;
  // }
}

class _SfThumbShape extends SfThumbShape {
  _SfThumbShape(dynamic min, dynamic max) {
    this.min = (min.runtimeType == DateTime
        ? min.millisecondsSinceEpoch.toDouble()
        : min) as double;
    this.max = (max.runtimeType == DateTime
        ? max.millisecondsSinceEpoch.toDouble()
        : max) as double;
  }

  late double min;
  late double max;

  @override
  void paint(PaintingContext context, Offset center,
      {required RenderBox parentBox,
      required RenderBox? child,
      required SfSliderThemeData themeData,
      SfRangeValues? currentValues,
      dynamic currentValue,
      required Paint? paint,
      required Animation<double> enableAnimation,
      required TextDirection textDirection,
      required SfThumb? thumb}) {
    final double actualValue = (currentValue.runtimeType == DateTime
        ? currentValue.millisecondsSinceEpoch.toDouble()
        : currentValue) as double;

    paint = Paint();
    paint.color = Colors.white;

    final double radius = getPreferredSize(themeData).width / 2;
    context.canvas.drawCircle(center, radius, paint);
    if (child != null) {
      context.paintChild(
          child,
          Offset(center.dx - (child.size.width) / 2,
              center.dy - (child.size.height) / 2));
    }

    final Paint strokePaint = Paint()
      ..color = _colorOfValue(actualValue / 100)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    context.canvas.drawCircle(center, radius, strokePaint);
  }
}

class _DividerShape extends SfDividerShape {
  @override
  void paint(PaintingContext context, Offset center, Offset? thumbCenter,
      Offset? startThumbCenter, Offset? endThumbCenter,
      {required RenderBox parentBox,
      required SfSliderThemeData themeData,
      SfRangeValues? currentValues,
      dynamic currentValue,
      required Paint? paint,
      required Animation<double> enableAnimation,
      required TextDirection textDirection}) {
    bool isActive;
    switch (textDirection) {
      case TextDirection.ltr:
        isActive = center.dx <= thumbCenter!.dx;
        break;
      case TextDirection.rtl:
        isActive = center.dx >= thumbCenter!.dx;
        break;
    }

    final double actualValue = (currentValue.runtimeType == DateTime
        ? currentValue.millisecondsSinceEpoch.toDouble()
        : currentValue) as double;

    context.canvas.drawCircle(
        center,
        5,
        Paint()
          ..isAntiAlias = true
          ..style = PaintingStyle.fill
          ..color =
              isActive ? _colorOfValue(actualValue / 100) : AppColors.colorE7);
  }
}
