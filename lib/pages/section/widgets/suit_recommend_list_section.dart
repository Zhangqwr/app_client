import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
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

    List<Widget> rowsList = [
      // 标题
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

    List<List<MarketListItemModel>> sectionGroupList = [];
    int columnNumber = 2;
    final itemWidth = (MediaQuery.of(context).size.width -
            Dimens.screenPadding * 2 -
            (columnNumber - 1) * 10) /
        columnNumber;
    for (int i = 0; i < subItems.length; i++) {
      final item = subItems[i];
      // 取整，划分行
      final y = i ~/ columnNumber; // 010101

      if (sectionGroupList.length <= y) {
        sectionGroupList.add([]);
      }
      final sectionItemList = sectionGroupList[y];
      sectionItemList.add(item);
    }
    for (var sectionItemList in sectionGroupList) {
      List<Widget> rowsWidget = [];
      for (int i = 0; i < columnNumber; i++) {
        if (i < sectionItemList.length) {
          final item = sectionItemList[i];
          rowsWidget.add(buildMarket(context, itemWidth, item));
        } else {
          rowsWidget.add(buildMarket(context, itemWidth, null));
        }
      }
      rowsList.add(Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: rowsWidget,
      ));
    }

    return Column(
      children: [
        // 底部留白
        if (!this.isFirst)
          Container(
            height: 6,
            color: AppColors.mainBackground,
          ),
        Container(
            padding: EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
            child: Column(
              children: rowsList,
            ))
      ],
    );
  }

  /// 创建单个物品卡片
  Widget buildMarket(
      BuildContext context, double itemWidth, MarketListItemModel? item) {
    if (item != null) {
      return Container(
        width: itemWidth,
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
        width: itemWidth,
      );
    }
  }
}
