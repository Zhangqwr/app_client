import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/utils.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/// 外观筛选项
class ItemAppearance extends StatefulWidget {
  const ItemAppearance({
    Key? key,
    required this.marketHashName,
    required this.appearanceList,
    required this.exterior,
    required this.callBack,
    required this.currency,
  }) : super(key: key);

  final List<LowPriceOut> appearanceList;
  final String marketHashName;
  final String exterior;
  final Function callBack;
  final String currency;

  @override
  _ItemAppearanceState createState() => _ItemAppearanceState();
}

class _ItemAppearanceState extends State<ItemAppearance> {
  String? childIndexMarketHashName;

  String? childIndexLowPrice;

  //  普通
  //  普通    StatTrak™
  //  普通    纪念品
  //  ★   ★ StatTrak™
  //  ★

  // 普通、★、(StatTrak™、Souvenir、★ StatTrak™)
  List<List<LowPriceOut>> ordinary = [[], []];

  String defaultCategory = '';

  bool switchingState = false;

  String exterior = '';

  @override
  void initState() {
    super.initState();
    for (var value in widget.appearanceList) {
      if (value.marketHashName?.contains('Souvenir') == true ||
          value.marketHashName?.contains('StatTrak™') == true ||
          value.marketHashName?.contains('★ StatTrak™') == true) {
        ordinary[1].add(value);
      } else {
        ordinary[0].add(value);
      }
    }
    if (ordinary[1].isNotEmpty) {
      for (var value in ordinary[1]) {
        if (value.marketHashName?.contains('Souvenir') == true) {
          defaultCategory = S.current.anniversary;
        } else {
          defaultCategory = 'St';
        }
        // if (value.marketHashName?.contains('Souvenir') == true) {
        //   defaultCategory = '纪念';
        // } else if (value.marketHashName?.contains('★ StatTrak™') == true){
        //   defaultCategory = '暗金';
        // } else if (value.marketHashName?.contains('StatTrak™') == true) {
        //   defaultCategory = 'St';
        // }
      }
    }
    if (widget.marketHashName.contains('Souvenir') ||
        widget.marketHashName.contains('★ StatTrak™') ||
        widget.marketHashName.contains('StatTrak™')) {
      switchingState = true;
    }
    childIndexMarketHashName = widget.marketHashName;
    if (switchingState) {
      for (var value in ordinary[1]) {
        if (value.exterior == widget.exterior) {
          childIndexLowPrice = value.lowPrice.toString();
        }
      }
    } else if (!switchingState) {
      for (var value in ordinary[0]) {
        if (value.exterior == widget.exterior) {
          childIndexLowPrice = value.lowPrice.toString();
        }
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 判断有 纪念品和St的时候显示
        if (ordinary[1].isNotEmpty)
          Container(
              margin: const EdgeInsets.only(left: 15),
              padding: const EdgeInsets.only(left: 12.0, right: 12.0),
              height: 50,
              decoration: const BoxDecoration(
                color: Color(0xFFF3F4F4),
                borderRadius: BorderRadius.all(Radius.circular(3.0)),
              ),
              child: InkWell(
                onTap: () {
                  LowPriceOut? currentSelectValue;
                  if (!switchingState) {
                    for (var value in ordinary[1]) {
                      if (value.exterior == widget.exterior) {
                        currentSelectValue = value;
                        break;
                      }
                    }
                  } else if (switchingState) {
                    for (var value in ordinary[0]) {
                      if (value.exterior == widget.exterior) {
                        currentSelectValue = value;
                        break;
                      }
                    }
                  }

                  if (currentSelectValue != null) {
                    EventTrackerSelling.clickMallSellingExteriorFilter(
                        currentSelectValue.categoryExterior);
                    childIndexLowPrice = currentSelectValue.lowPrice.toString();
                    childIndexMarketHashName =
                        currentSelectValue.marketHashName.toString();
                    widget.callBack(childIndexMarketHashName);
                    switchingState = !switchingState;
                    setState(() {});
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 15,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconFont(
                            IconNames.icon_qiehuan_3,
                            size: 9,
                            color: '#5D6065',
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 3),
                            child: Text(
                              switchingState
                                  ? S.current.ordinary
                                  : defaultCategory,
                              style: TextStyle(
                                fontSize: 24.customFit,
                                color: Color(0xFF999999),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: GetPriceShowWidget(
                        lowPrice: childIndexLowPrice,
                        currency: widget.currency,
                        currencySize: 20.0,
                        priceSize: 22.0,
                        fontFamily: 'DINXPrice',
                        color: Color(0xFF999999),
                        fontWeight: fontWeightRegular
                      ),
                      // Text(
                      //   childIndexLowPrice
                      //       .toString()
                      //       .insertSymbolAtStart(currency: widget.currency),
                      //   style: const TextStyle(
                      //     fontSize: 10,
                      //     color: Color(0xFF999999),
                      //     fontWeight: FontWeight.w400,
                      //   ),
                      // ),
                    ),
                  ],
                ),
              )),
        // 磨损列表
        Expanded(
          child: buildBody(),
        )
      ],
    );
  }

  Widget buildBody() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(left: 10),
      child: ListView.builder(
        //解决无限高度问题
        shrinkWrap: true,
        //禁用滑动事件
        // physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: switchingState ? ordinary[1].length : ordinary[0].length,
        itemBuilder: (context, index) {
          final item = switchingState ? ordinary[1][index] : ordinary[0][index];
          return Container(
            decoration: BoxDecoration(
              color: childIndexMarketHashName == item.marketHashName
                  ? const Color(0xFFFFE9DB)
                  : const Color(0xFFF3F4F4),
              borderRadius: const BorderRadius.all(Radius.circular(3.0)),
            ),
            margin: const EdgeInsets.only(right: 10.0),
            padding: const EdgeInsets.only(left: 12.0, right: 12.0),
            child: InkWell(
              onTap: () {
                EventTrackerSelling.clickMallSellingExteriorFilter(
                    item.categoryExterior);
                widget.callBack(item.marketHashName);
                childIndexMarketHashName = item.marketHashName.toString();
                switchStatusColor(item.marketHashName.toString());
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.exterior != null ? item.exterior! : '-',
                    style: TextStyle(
                      fontSize: 24.customFit,
                      fontFamily: 'DINCPrice',
                      color: switchStatusColor(item.marketHashName.toString())
                          ? const Color(0xFFFF6B10)
                          : const Color(0xFF999999),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  GetPriceShowWidget(
                    lowPrice: item.lowPrice,
                    currency: item.localCurrency,
                    currencySize: 20.0,
                    priceSize: 22.0,
                    fontFamily: 'DINXPrice',
                    color: switchStatusColor(item.marketHashName.toString())
                          ? const Color(0xFFFF6B10)
                          : const Color(0xFF999999),
                    fontWeight: fontWeightRegular
                  ),
                  // Text(
                  //   item.lowPrice != null
                  //       ? item.lowPrice!
                  //           .insertSymbolAtStart(currency: widget.currency)
                  //       : '--',
                  //   style: TextStyle(
                  //     fontSize: 24.customFit,
                  //     fontFamily: 'DINXPrice',
                  //     color: switchStatusColor(item.marketHashName.toString())
                  //         ? const Color(0xFFFF6B10)
                  //         : const Color(0xFF999999),
                  //     fontWeight: FontWeight.w400,
                  //   ),
                  // ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool switchStatusColor(String? marketHashName) {
    if (marketHashName != null) {
      if (childIndexMarketHashName == marketHashName) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }
}
