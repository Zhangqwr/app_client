import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/level_details/widgets/inventory_summary.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_picker_model.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_picker.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

typedef ReadyWantPageFinished = Function(List<SteamInventoryWrapper>? items);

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
      margin: const EdgeInsets.all(Dimens.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.current.wantSupply,
            style: const TextStyle(
              color: AppColors.color000,
              fontWeight: FontWeight.w500,
              fontSize: 17,
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 10),
            child: Row(
              children: [
                SizedBox(
                  height: 88,
                  child: AccessorySimpleCover(
                    url: SteamUtils.buildImage(
                      withToken: widget.item.itemIcon ?? '',
                    ),
                    rarityColor:
                        showRarityStrColor(widget.item.item?.rarityColor),
                    aspectRatio: 133 / 88,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 11.0),
                    child: SizedBox(
                      height: 83,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item.itemName.toString(),
                            maxLines: 100,
                            style: const TextStyle(
                              fontSize: 16.0,
                              color: AppColors.color000,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.item.amount
                                      .toStringAsFixed(2)
                                      .insertSymbolAtStart(),
                                  style: const TextStyle(
                                      color: AppColors.primaryYellow,
                                      fontSize: 16.0),
                                ),
                                Text(
                                    '${S.current.wantNum} ${widget.item.remainNum.toString()} ${S.current.piece}'),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          InventorySummary(stream: _inventorySubject),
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
                _inventorySubject.value =
                    _inventorySubject.value.copyWith(selected: items.length);
              },
            ),
          ),
          SafeAreaBar(
            children: [
              const Divider(
                height: 1,
              ),
              Column(
                children: [
                  Gaps.vGap10,
                  YellowButtonWidget(
                    height: 37,
                    text: S.current.supplyAndSendOffer,
                    onPressed: () {
                      if (widget.onFinished != null) {
                        widget.onFinished!(_pocket.isNotEmpty
                            ? List.from(_pocket.items)
                            : null);
                      }
                    },
                  )
                ],
                crossAxisAlignment: CrossAxisAlignment.stretch,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
