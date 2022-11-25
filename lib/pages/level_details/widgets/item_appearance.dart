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
    required this.exteriorShort,
    required this.callBack,
    required this.currency,
  }) : super(key: key);

  final List<LowPriceOut> appearanceList;
  final String marketHashName;
  final String exteriorShort;
  final Function callBack;
  final String currency;

  @override
  _ItemAppearanceState createState() => _ItemAppearanceState();
}

class _ItemAppearanceState extends State<ItemAppearance> {
  /// 当前正在显示的hashName（防止刷新不及时）
  String? _marketHashName;

  // 普通类型数据
  List<LowPriceOut> listOrdinary = [];

  // St或者纪念品等特殊类型数据
  List<LowPriceOut> listSpecial = [];

  // St和普通对应的关联价格
  String? childIndexLowPrice;

  // 切换按钮显示St还是纪念品
  String specialTypeName = '';

  // 切换按钮显示 普通 还是 ★
  String ordinaryTypeName = '';

  // 切换按钮状态（false表示当前是普通状态，显示特殊状态的切换按钮）
  bool switchingState = false;

  @override
  void initState() {
    super.initState();
    _marketHashName = widget.marketHashName;
    // 初始化数据源
    listSpecial.clear();
    listOrdinary.clear();
    for (var value in widget.appearanceList) {
      if (hashNameIsSpecial(value.marketHashName)) {
        listSpecial.add(value);
      } else {
        listOrdinary.add(value);
      }
    }
    print(listSpecial);
    print(listOrdinary);

    // 普通
    // 普通    StatTrak™
    // 普通    Souvenir
    // ★   ★ StatTrak™
    // ★

    /// 确认切换类型是St还是纪念品
    if (listSpecial.isNotEmpty) {
      for (var value in listSpecial) {
        if (specialTypeName.isNotEmpty) {
          break;
        }
        if (value.marketHashName?.contains('Souvenir') == true) {
          specialTypeName = 'Svn';
        } else if (value.marketHashName?.contains('★ StatTrak™') == true) {
          specialTypeName = '★ St™';
        } else if (value.marketHashName?.contains('StatTrak™') == true) {
          specialTypeName = 'St™';
        } else {
          specialTypeName = 'St';
        }
      }
    }

    /// 确认切换类型是  普通  还是  ★
    if (listOrdinary.isNotEmpty) {
      for (var value in listOrdinary) {
        if (ordinaryTypeName.isNotEmpty) {
          break;
        }
        if (value.marketHashName?.contains('★') == true
        ) {
          ordinaryTypeName = '★';
        } else {
          ordinaryTypeName = 'Normal';
        }
      }
    }

    /// 确认切换按钮状态
    if (hashNameIsSpecial(widget.marketHashName)) {
      switchingState = true;
    }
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
        if (listSpecial.isNotEmpty && childIndexLowPrice != null)
          buildSwitchBtnWidget(),
        // 磨损列表
        Expanded(
          child: buildBody(),
        )
      ],
    );
  }

  /// 创建切换按钮
  Widget buildSwitchBtnWidget() {
    return Container(
        margin: const EdgeInsets.only(left: 15),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: const BoxDecoration(
          color: AppColors.textFieldBackground,
          borderRadius: BorderRadius.all(Radius.circular(3.0)),
        ),
        child: InkWell(
          onTap: () {
            LowPriceOut? targetValue;
            final targetListData = switchingState ? listOrdinary : listSpecial;
            for (var value in targetListData) {
              if (value.exteriorShort == widget.exteriorShort) {
                targetValue = value;
                break;
              }
            }

            if (targetValue != null) {
              EventTrackerSelling.clickMallSellingExteriorFilter(
                  targetValue.categoryExterior);
              _marketHashName = targetValue.marketHashName.toString();
              widget.callBack(_marketHashName);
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
                        switchingState ? ordinaryTypeName : specialTypeName,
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
        ));
  }

  /// 创建外观列表
  Widget buildBody() {
    final itemsData = switchingState ? listSpecial : listOrdinary;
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
                  _marketHashName = item.marketHashName.toString();
                  widget.callBack(_marketHashName);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 磨损度
                    Text(
                      item.exteriorShort != null ? item.exteriorShort! : '-',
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
    if (marketHashName != null && _marketHashName == marketHashName) {
      return true;
    }
    return false;
  }

  /// hashName是否属于特殊类型
  bool hashNameIsSpecial(String? hashName) {
    if (hashName != null) {
      return hashName.contains('Souvenir') == true ||
          hashName.contains('StatTrak™') == true ||
          hashName.contains('★ StatTrak™') == true;
    }
    return false;
  }

  // 更新St和普通对应的关联价格
  void updateChildIndexLowPrice() {
    // 防止St和普通的磨损度不对应（例如St有略有磨损，而普通上边没有）
    childIndexLowPrice = null;
    final targetListData = switchingState ? listOrdinary : listSpecial;

    for (var value in targetListData) {
      if (value.exteriorShort == widget.exteriorShort) {
        childIndexLowPrice = value.lowPrice.toString();
        break;
      }
    }
  }
}
