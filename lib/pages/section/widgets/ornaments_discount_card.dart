import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';

/*
饰品卡片带折扣标识视图
*/
class OrnamentsDiscountCard extends StatelessWidget {
  final MarketListItemModel item;
  final GestureTapCallback? onTap;

  const OrnamentsDiscountCard({Key? key, required this.item, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    const double borderRadius = 4;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          // decoration: const BoxDecoration(
          //   color: Colors.white, // 底色
          // ),
          child: Stack(
            children: [
              Column(
                children: <Widget>[
                  // 封面组件
                  AccessoryCover(
                      data: item,
                      borderRadius: BorderRadius.all(Radius.circular(4))),
                  // 标题、价格内容显示
                  _buildItemInfo(context),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  /*
  基础信息组件
  */
  Widget _buildItemInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(),
            child: Text(
              item.base.localMarket ?? '',
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 26.customFit,
                height: 1.1,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 5),
          _buildPrice(context)
        ],
      ),
    );
  }

  /*
  价格组件
  */
  Widget _buildPrice(BuildContext context) {
    List<Widget> widgets = [];
    widgets.add(GetPriceShowWidget(
        price: item.base.localMinSellPrice,
        currency: item.base.currencyLocal));
    widgets.add(Gaps.hGap8);
      // steam价格折扣
      if (item.steamPricePercentageStr != null)
        widgets.add(Container(
              alignment:Alignment.centerLeft,
            decoration: BoxDecoration(
              color: AppColors.fromHex(item.steamPricePercentageColor, alpha: 0.2),
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            padding: const EdgeInsets.all(3),
            child: Text(
              '${item.steamPricePercentageStr}',
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                // decoration: TextDecoration.lineThrough,
                color: AppColors.fromHex(item.steamPricePercentageColor),
                fontSize: 14.customFit,
              ),
            ),
          ),
        );
    widgets.add(Flexible(child:Container()));

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: widgets,
    );
  }

  String formatNumberShow(int? number) {
    int result = number ?? 0;
    if (result > 99) {
      return '99+';
    } else {
      return '$result';
    }
  }
}
