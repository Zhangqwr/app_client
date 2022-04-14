import 'dart:math';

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
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    final double coverHeight = AccessoryImageDimens.h136.h;
    return Column(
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
                  style: const TextStyle(
                    color: AppColors.color000,
                    fontWeight: fontWeightBold,
                    fontSize: 15,
                  ),
                ),
                Gaps.vGap10,
                // 封面、名称、价格
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: coverHeight,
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
                          constraints: BoxConstraints(minHeight: coverHeight),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.item.itemName.toString(),
                                maxLines: 2,
                                softWrap: false,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.0,
                                  color: AppColors.color000,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    widget.item.amount
                                        .toStringAsFixed(2)
                                        .insertSymbolAtStart(),
                                    style: const TextStyle(
                                        color: AppColors.primaryYellow,
                                        fontSize: 10.0),
                                  ),
                                  Text(
                                    '${S.current.wantNum}：${widget.item.remainNum.toString()}',
                                    style: const TextStyle(
                                        color: AppColors.color333,
                                        fontSize: 12),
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
                    enableSearch: false,
                    enableSummary: false,
                    enablePickSummary: false,
                    padding: EdgeInsets.zero,
                    modelBuilder: () => SteamInventoryPickerModel(
                      filterName: widget.marketHashName,
                      onLoadData: (data) {
                        _inventorySubject.value =
                            _inventorySubject.value.copyWith(total: data.total);
                      },
                    ),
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
        Container(
          decoration: const BoxDecoration(
              color: AppColors.colorFFF,
              border: Border(
                  top:
                      BorderSide(width: 0.5, color: AppColors.mainBackground))),
          padding: EdgeInsets.only(
            top: 15,
            bottom: max(20.0, MediaQuery.of(context).padding.bottom),
            left: Dimens.screenPadding,
            right: Dimens.screenPadding,
          ),
          child: BtnCustomWidget(
            title: S.of(context).supplyAndSendOffer,
            minWidth: 0,
            height: 0,
            titleSize: 13,
            titleFontWeight: fontWeightMedium,
            titleColor: AppColors.colorFFF,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
            onPressed: () {
              if (widget.onFinished != null) {
                widget.onFinished!(
                    _pocket.isNotEmpty ? List.from(_pocket.items) : null);
              }
            },
          ),
        ),
      ],
    );
  }
}
