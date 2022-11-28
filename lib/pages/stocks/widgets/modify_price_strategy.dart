import 'package:cs2go_app/constants/colors.dart';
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

final ranges = [0.3, 0.6, 0.7, 0.9, 1.0];
final colors = [
  AppColors.fromHex("#FF6B10"),
  AppColors.fromHex("#EAA04C"),
  AppColors.fromHex("#30AF50"),
  AppColors.fromHex("#F43040"),
  AppColors.fromHex("#D40011"),
];
final tips = [
  "极速出售价格",
  "较快出售价格",
  "正常出售价格",
  "较慢出售价格",
  "极慢出售价格",
];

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

String _tipOfValue(double value) {
  final index = ranges.indexWhere((element) => element >= value);
  return tips[index];
}

class _ModifyPriceStrategyState extends State<ModifyPriceStrategy>
    with TickerProviderStateMixin {
  late final TabController tabController = TabController(length: 2, vsync: this)
    ..addListener(() {
      setState(() {
        Log.d("msg");
      });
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
              labelPadding: EdgeInsets.only(
                right: 20,
              ),
              indicatorWidth: 30,
            ),
            labelPadding: const EdgeInsets.only(
              right: 20,
            ),
            labelColor: AppColors.color333,
            labelStyle:
                TextStyle(fontSize: 28.customFit, fontWeight: FontWeight.bold),
            unselectedLabelColor: AppColors.color666,
            unselectedLabelStyle: TextStyle(fontSize: 26.customFit),
            isScrollable: true,
            controller: tabController,
            tabs: [
              Tab(
                text: "推荐定价",
              ),
              Tab(
                text: "Steam定价",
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
              padding: EdgeInsets.only(left: 15, right: 15, top: 10),
              child: SizedBox(
                height: 40,
                child: Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: AppButton.negative(
                        alignment: Alignment.center,
                        text: S.current.close,
                        onPressed: widget.onCancel,
                      ),
                    ),
                    Gaps.hGap10,
                    Flexible(
                      flex: 3,
                      child: AppButton.positive(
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
                text: "超低价定价",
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
                text: "一键定价",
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
                text: "Steam原价",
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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(_tipOfValue(_steamPercent / 100)),
        SfSliderTheme(
          data: SfSliderThemeData(
            overlayColor: Colors.transparent,
            overlayRadius: 15,
          ),
          child: SfSlider(
            min: min,
            max: max,
            value: _steamPercent,
            showLabels: false,
            showTicks: false,
            enableTooltip: true,
            stepSize: 1,
            // showDividers: true,
            // interval: 10,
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

Color _colorOfValue(double value) {
  final index = ranges.indexWhere((element) => element >= value);
  return colors[index];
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
    final double actualValueInPercent =
        ((actualValue - min) * 100) / (max - min);
    final Paint trackPaint = Paint();

    // bg
    trackPaint.color = AppColors.fromHex("#E6E6E6");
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

    final color = _colorOfValue(actualValueInPercent / 100);
    // low volume track.
    trackPaint.color = color;
    final Rect lowVolumeRect = Rect.fromLTRB(
        trackRect.left, trackRect.top, thumbCenter!.dx, trackRect.bottom);
    context.canvas.drawRect(lowVolumeRect, trackPaint);
  }

  double _getTrackIntermediatePosition(Rect trackRect, double percent) {
    final double actualValue = ((percent * (max - min)) + min) / 100;
    return (((actualValue - min) / (max - min)) * trackRect.width) +
        trackRect.left;
  }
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

    final double actualValueInPercent =
        ((actualValue - min) * 100) / (max - min);

    paint = Paint();
    paint.color = _colorOfValue(actualValueInPercent / 100);

    super.paint(context, center,
        parentBox: parentBox,
        themeData: themeData,
        currentValue: currentValue,
        paint: paint,
        enableAnimation: enableAnimation,
        textDirection: textDirection,
        thumb: thumb,
        child: child);
  }
}
