import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_status.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

abstract class SteamStockData {
  /// 封面数据
  AccessoryCoverData get coverData;

  /// 名称
  String? get name;

  /// 售卖价格
  double get price;

  String get currency;

  /// 磨损值
  double get abrasion;

  /// 是否可以使用
  bool get unavailable;

  /// 是否在售卖中
  bool get selling;

  /// 冷却截止时间
  DateTime? get lockEndDate;

  /// 用于查看详情的id
  String? get assetsId;

  /// 款式
  String? get phaseName;

  List<SteamInventorySticker> get stickers;
}

extension Convenient on SteamStockData {
  /// 是否在冷却中
  bool get locking =>
      lockEndDate != null && lockEndDate!.isAfter(DateTime.now());

  String get lockCounter {
    if (lockEndDate == null) {
      return '';
    }
    int diff = (lockEndDate!.millisecondsSinceEpoch -
            DateTime.now().millisecondsSinceEpoch) ~/
        1000;
    // diff = 93600;
    if (diff < 0) {
      return '0${S.current.hour}';
    }
    // 86400 = 24 * 60 * 60
    // 3600 = 60 * 60
    return "${diff ~/ 3600}${S.current.hour}";

    // int day = diff ~/ 86400;
    // int hour = diff % 86400 ~/ 3600;
    // int minutes = diff % 60 == 0 ? diff % 3600 ~/ 60 : diff % 3600 ~/ 60 + 1;
    // String ret = "$minutes分";
    // if (day > 0) {
    //   ret = "$day天$hour时" + ret;
    // } else if (hour > 0) {
    //   ret = "$hour时" + ret;
    // }
    // return ret;
  }

  /// 是否可以选中上架
  bool get selectable => !locking && !selling && !unavailable;
}

/// 用于显示steam库存饰品
class SteamStock extends StatelessWidget with AccessoryBuilder {
  /// 依赖数据
  final SteamStockData data;

  /// 是否显示图片四周的选中框
  final bool selected;

  /// 是否可用，不可用的文字会变半透明
  final bool usable;

  /// 是否允许显示正在售卖、冷却的标志
  final bool enableStatusTag;

  static double defaultRadius = 4.0;

  /// 构建默认的四角 borderRadius
  static BorderRadius allBorderRadius() {
    return BorderRadius.all(Radius.circular(defaultRadius));
  }

  /// 构建默认的顶部 borderRadius
  static BorderRadius topBorderRadius() {
    return BorderRadius.only(
      topLeft: Radius.circular(defaultRadius),
      topRight: Radius.circular(defaultRadius),
    );
  }

  const SteamStock({
    Key? key,
    required this.data,
    this.enableStatusTag = true,
    this.selected = false,
    required this.usable,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      borderOnForeground: true,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.transparent),
        borderRadius: SteamStock.allBorderRadius(),
      ),
      child: ClipRRect(
        borderRadius: SteamStock.allBorderRadius(),
        child: Column(
          children: [
            /// 图片部分
            Stack(
              children: [
                /// 图片
                AccessoryCover(
                  data: data.coverData,
                  borderRadius: SteamStock.topBorderRadius(),
                  bottomSafeArea: data.abrasion > 0 ? 20 : 0,
                ),

                /// 磨损+款式
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Column(
                    children: [
                      /// 款式
                      if (data.phaseName != null && data.phaseName!.isNotEmpty)
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(3),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.55),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(1))),
                                padding: EdgeInsets.symmetric(
                                    vertical: 1.5, horizontal: 6),
                                child: Text(
                                  data.phaseName ?? '',
                                  style: TextStyle(
                                      color: AppColors.colorFFF,
                                      fontSize: 16.customFit),
                                ),
                              ),
                            )
                          ],
                        ),

                      /// 磨损
                      if (data.abrasion > 0)
                        AccessoryAbrasion(
                          value: data.abrasion,
                          enableText: true,
                          textPadding:
                              const EdgeInsets.only(left: 4, right: 4, top: 4),
                          backgroundColor: Colors.black.withOpacity(0.5),
                          textColor: Colors.white,
                          arrowColor: '#FFFFFF',
                          textFontSize: 6,
                        )
                    ],
                  ),
                ),

                /// 印花
                if (data.stickers.isNotEmpty)
                  Positioned(
                    right: Dimens.gap4,
                    bottom: Dimens.gap4,
                    child: AccessorySticker(
                      urls: data.stickers,
                      enableWear: false,
                      spacing: 0,
                    ),
                  ),
                if (selected) ...[
                  Positioned(
                    top: 0,
                    left: 0,
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(defaultRadius),
                          topRight: Radius.circular(defaultRadius),
                        ),
                        border: Border.all(
                          color: AppColors.primaryAuxiliaryYellow,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: data.abrasion > 0 ? Dimens.gap24 : Dimens.gap8,
                    right: Dimens.gap8,
                    child: IconFont(
                      IconNames.icon_select,
                      size: 12,
                    ),
                  ),
                ],
              ],
            ),

            /// 名称价格部分
            GestureDetector(
              onTap: () {
                turnToSecondaryDetails(
                    context: context,
                    fromMarket: true,
                    appAsset: null,
                    hashName: null,
                    steamAppAsset: data.assetsId);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: Dimens.gap6,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildNameText(
                        text: data.name ?? "", opacity: usable ? 1.0 : 0.5),
                    SizedBox(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: buildBoldPriceText(
                              text: data.price,
                              currency: data.currency,
                              opacity: usable ? 1.0 : 0.5,
                            ),
                          ),
                          if (enableStatusTag && (data.selling))
                            const SteamInventoryStatus(
                              type: SteamInventoryStatusType.selling,
                            ),
                          if (enableStatusTag && data.locking)
                            Row(
                              children: [
                                IconFont(
                                  IconNames.icon_time,
                                  size: 10,
                                ),
                                const SizedBox(
                                  width: Dimens.gap4,
                                ),
                                Text(
                                  data.lockCounter,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.disabledBtnText,
                                  ),
                                ),
                              ],
                            )
                          else if (enableStatusTag && data.unavailable)
                            const SteamInventoryStatus(
                              type: SteamInventoryStatusType.unavailable,
                            ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

typedef SteamStockSelectableResolver = bool Function(bool select);
typedef SteamStockSelectableConfirm = Function(bool value);

class SteamStockSelectable extends StatefulWidget {
  final SteamStockData data;
  final bool initValue;
  final bool usable;

  /// 是否允许显示正在售卖的标志
  final bool enableSellingMarker;
  final SteamStockSelectableResolver? selectResolver;
  final SteamStockSelectableConfirm? onValueChange;

  const SteamStockSelectable({
    Key? key,
    required this.data,
    required this.usable,
    this.onValueChange,
    this.initValue = false,
    this.selectResolver,
    this.enableSellingMarker = true,
  }) : super(key: key);

  @override
  _SteamStockSelectableState createState() => _SteamStockSelectableState();
}

class _SteamStockSelectableState extends State<SteamStockSelectable> {
  bool _selected = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.initValue;
  }

  @override
  void didUpdateWidget(covariant SteamStockSelectable oldWidget) {
    _selected = widget.initValue;
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: SteamStock(
        data: widget.data,
        enableStatusTag: widget.enableSellingMarker,
        selected: _selected,
        usable: widget.usable,
      ),
      onTap: () {
        bool value = !_selected;
        if (widget.selectResolver != null) {
          value = widget.selectResolver!(_selected);
        }
        if (value == _selected) {
          return;
        }
        if (widget.onValueChange != null) {
          widget.onValueChange!(value);
        }
        setState(() {
          _selected = value;
        });
      },
    );
  }
}
