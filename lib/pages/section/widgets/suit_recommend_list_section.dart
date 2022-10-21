import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/pages/section/model/suit_list_item_model.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:flutter/material.dart';

/// 套装推荐列表分组视图
class SuitRecommendListSection extends StatelessWidget {
  final SuitListItemModel item;
  final bool isFirst;

  const SuitRecommendListSection(
      {Key? key, required this.item, required this.isFirst})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final subItems = this.item.items;
    List<MarketListItemModel> leftDataList = [];
    List<MarketListItemModel> rightDataList = [];

    List<Widget> rowsList = [
      if (!this.isFirst)
        Container(
          height: 6,
          color: AppColors.mainBackground,
        ),
      SizedBox(
        height: 44,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 6,
              height: 2,
              color: AppColors.color333,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                // 多语言
                (currentLocale.value?.languageCode == "zh"
                    ? this.item.base.nameZh
                    : (currentLocale.value?.languageCode == "en"
                        ? this.item.base.nameEn
                        : (currentLocale.value?.languageCode == "thai"
                            ? this.item.base.nameThai
                            : this.item.base.nameThai))),
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 15,
                    fontWeight: fontWeightMedium),
              ),
            ),
            Container(
              width: 6,
              height: 2,
              color: AppColors.color333,
            ),
          ],
        ),
      )
    ];

    for (int i = 0; i < subItems.length; i++) {
      final item = subItems[i];
      final y = i % 2; // 010101

      if (y == 0) {
        leftDataList.add(item);
      } else if (y == 1) {
        rightDataList.add(item);
      }
    }
    for (int i = 0; i < leftDataList.length; i++) {
      final itemLeft = leftDataList[i];
      MarketListItemModel? itemRight;
      if (rightDataList.length > i) {
        itemRight = rightDataList[i];
      }
      rowsList.add(Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildMarket(context, itemLeft),
          SizedBox(
            width: 10,
          ),
          buildMarket(context, itemRight != null ? itemRight : null),
        ],
      ));
    }

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: rowsList,
      ),
    );
  }

  /// 创建单个物品卡片
  Widget buildMarket(BuildContext context, MarketListItemModel? item) {
    final width =
        (MediaQuery.of(context).size.width - Dimens.screenPadding * 2 - 10) *
            0.5;
    if (item != null) {
      return Container(
        width: width,
        child: OrnamentsCard(
          item: item,
          clean: true,
          onTap: () {
            EventTrackerSection.clickSuitRecommendSection(context,
                this.item.base.suitId, item.base.marketHashName.toString());
            NavigatorUtils.push(
              context,
              AccessoryCategoryDetailPageRoute(
                marketHashName: item.base.marketHashName.toString(),
              ),
            );
          },
        ),
      );
    } else {
      return Container(
        width: width,
      );
    }
  }
}
