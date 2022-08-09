import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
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

  // St和普通对应的关联价格
  String? childIndexLowPrice;

  //  普通
  //  普通    StatTrak™
  //  普通    纪念品
  //  ★   ★ StatTrak™
  //  ★

  // 普通、★、(StatTrak™、Souvenir、★ StatTrak™)
  List<List<LowPriceOut>> ordinary = [[], []];

  // 区分St还是纪念品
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
      }
    }
    if (widget.marketHashName.contains('Souvenir') ||
        widget.marketHashName.contains('★ StatTrak™') ||
        widget.marketHashName.contains('StatTrak™')) {
      switchingState = true;
    }
    childIndexMarketHashName = widget.marketHashName;
    updateChildIndexLowPrice();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ItemAppearance oldWidget) {
    super.didUpdateWidget(oldWidget);

    updateChildIndexLowPrice();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 判断有 纪念品和St的时候显示
        if (ordinary[1].isNotEmpty && childIndexLowPrice != null)
          Container(
              margin: const EdgeInsets.only(left: 15),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: const BoxDecoration(
                color: AppColors.textFieldBackground,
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
                    childIndexMarketHashName =
                        currentSelectValue.marketHashName.toString();
                    widget.callBack(childIndexMarketHashName);
                    switchingState = !switchingState;
                    updateChildIndexLowPrice();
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
                          color: Color(0xFF999999),
                          fontWeight: fontWeightRegular),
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
    final itemsData = switchingState ? ordinary[1] : ordinary[0];
    return Container(
      margin: const EdgeInsets.only(left: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        child: Row(
          children: itemsData.map((item) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: switchStatusColor(item.marketHashName.toString())
                    ? AppColors.primaryYellowBg
                    : AppColors.textFieldBackground,
                borderRadius: const BorderRadius.all(Radius.circular(3.0)),
              ),
              margin: const EdgeInsets.only(right: 10.0),
              child: InkWell(
                onTap: () {
                  EventTrackerSelling.clickMallSellingExteriorFilter(
                      item.categoryExterior);
                  widget.callBack(item.marketHashName);
                  childIndexMarketHashName = item.marketHashName.toString();
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 磨损度
                    Text(
                      item.exterior != null ? item.exterior! : '-',
                      style: TextStyle(
                        fontSize: 24.customFit,
                        color: switchStatusColor(item.marketHashName.toString())
                            ? AppColors.primaryYellow
                            : AppColors.color999,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    // 价格
                    GetPriceShowWidget(
                        lowPrice: item.lowPrice,
                        currency: item.localCurrency,
                        currencySize: 20.0,
                        priceSize: 22.0,
                        color: switchStatusColor(item.marketHashName.toString())
                            ? AppColors.primaryYellow
                            : AppColors.color999,
                        fontWeight: fontWeightRegular),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  bool switchStatusColor(String? marketHashName) {
    if (marketHashName != null && childIndexMarketHashName == marketHashName) {
      return true;
    }
    return false;
  }

  // 更新St和普通对应的关联价格
  void updateChildIndexLowPrice() {
    // 防止St和普通的磨损度不对应（例如St有略有磨损，而普通上边没有）
    childIndexLowPrice = null;
    if (switchingState) {
      for (var value in ordinary[0]) {
        if (value.exterior == widget.exterior) {
          childIndexLowPrice = value.lowPrice.toString();
        }
      }
    } else if (!switchingState) {
      for (var value in ordinary[1]) {
        if (value.exterior == widget.exterior) {
          childIndexLowPrice = value.lowPrice.toString();
        }
      }
    }
  }
}
