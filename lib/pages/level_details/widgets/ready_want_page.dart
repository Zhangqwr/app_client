import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/level_details/widgets/inventory_summary.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_picker_model.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/rich_text_builder.dart';
import 'package:cs2go_app/widgets/safe_area_bottom_single_button.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ReadyWantPageFinished = Function(List<SteamInventoryWrapper>? items);

/// 求购供应页面
class ReadyWantPage extends StatefulWidget {
  const ReadyWantPage(
      {Key? key,
      required this.item,
      required this.marketHashName,
      this.onFinished})
      : super(key: key);

  /// 求购详情
  final Wanted item;

  /// 显示指定饰品
  final String marketHashName;

  final ReadyWantPageFinished? onFinished;

  @override
  State<ReadyWantPage> createState() => _ReadyWantPageState();
}

class _ReadyWantPageState extends State<ReadyWantPage> {
  /// 选中的条目
  final Pocket<SteamInventoryWrapper> _pocket = Pocket();

  /// 动态更新 我的库存(0/0)
  late final BehaviorSubject<InventorySummarySnap> _inventorySubject =
      BehaviorSubject<InventorySummarySnap>.seeded(InventorySummarySnap.zero());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.barBackground,
      child: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(Dimens.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 标题：求购供应
                  Text(
                    S.current.wantSupply,
                    style: TextStyle(
                      color: AppColors.color000,
                      fontWeight: fontWeightBold,
                      fontSize: 30.customFit,
                    ),
                  ),
                  Gaps.vGap10,
                  // 封面、名称、价格
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AccessoryImageDimens.hW210.customFit,
                        child: AccessorySimpleCover(
                          url: SteamUtils.buildImage(
                            withToken: widget.item.itemIcon ?? '',
                          ),
                          rarityColor:
                              showRarityStrColor(widget.item.item?.rarityColor),
                          aspectRatio: AccessoryImageDimens.ratio210_136,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 11.0),
                          child: Container(
                            constraints: BoxConstraints(
                                minHeight:
                                    AccessoryImageDimens.hW210.customFit),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.item.localMarket.toString(),
                                  maxLines: 2,
                                  softWrap: false,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 28.customFit,
                                    color: AppColors.color000,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      widget.item.localUnitPrice
                                          .toStringAsFixed(2)
                                          .insertSymbolAtStart(
                                              currency:
                                                  widget.item.currencyLocal),
                                      style: TextStyle(
                                        color: AppColors.primaryYellow,
                                        fontSize: 26.customFit,
                                      ),
                                    ),
                                    RichTextBuilder.build(
                                      '${S.current.wantNum}：{${widget.item.remainNum.toString()}}',
                                      fontSize: 24.customFit,
                                      highlightFontSize: 24.customFit,
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gaps.vGap10,
                  InventorySummary(stream: _inventorySubject),
                  // 库存列表
                  Expanded(
                    child: SteamInventoryPicker(
                      enableSmallHorn: false,
                      enableSearch: false,
                      enableSummary: false,
                      enablePickSummary: false,
                      padding: EdgeInsets.zero,
                      modelBuilder: () => SteamInventoryPickerModel(
                        filterName: widget.marketHashName,
                        fixedItemPrice: widget.item.localUnitPrice,
                      )..afterLoadData = (data) {
                          _inventorySubject.value = _inventorySubject.value
                              .copyWith(total: data.total);
                        },
                      selectionChanged: (items) {
                        _pocket.reset(items: items);
                        _inventorySubject.value = _inventorySubject.value
                            .copyWith(selected: items.length);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeAreaBottomSingleButton(
            title: S.of(context).supplyAndSendOffer,
            backgroundColor: AppColors.barBackground,
            onPressed: () {
              if (_pocket.isEmpty) {
                toastInfo(S.current.selectSupplyGoods);
                return;
              }
              if (widget.onFinished != null) {
                widget.onFinished!(
                    _pocket.isNotEmpty ? List.from(_pocket.items) : null);
              }
            },
          ),
        ],
      ),
    );
  }
}
