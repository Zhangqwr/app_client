import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/fonts.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';

/*
饰品卡片视图 
*/
class OrnamentsCard extends StatelessWidget {
  final MarketListItemModel item;
  final GestureTapCallback? onTap;
  final int? index;

  const OrnamentsCard({Key? key, required this.item, this.index, this.onTap})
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
                    borderRadius: BorderRadius.all(Radius.circular(6))
                  ),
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
      margin: const EdgeInsets.only(left: 6, right: 6, bottom: 10, top: 10),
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
                color: AppColors.fromHex("#333333"),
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 价格（左侧）
        // getPriceShowWidget(
        //     item.base.localMinSellPrice, item.base.currencyLocal),
        GetPriceShowWidget(price: item.base.localMinSellPrice, currency: item.base.currencyLocal),
        Gaps.hGap8,
        // 价格百分比，暂时不需要
        // 在售数量
        if (item.pricePercentageStr != null)
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.fromHex(item.pricePercentageColor, alpha: 0.2),
                borderRadius: const BorderRadius.all(Radius.circular(2)),
              ),
              padding: const EdgeInsets.all(3),
              child: Text(
                '${item.pricePercentageStr}',
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  // decoration: TextDecoration.lineThrough,
                  color: AppColors.fromHex(item.pricePercentageColor),
                  fontSize: 14.customFit,
                  fontFamily: 'DINAlternateBold',
                ),
              ),
            ),
          ),
        // Expanded(child: Container()),
        Flexible(
            child: Text(
          '${item.base.sellVolume ?? 0}${S.of(context).currentSellingNum}',
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColors.color999,
            fontSize: 18.customFit,
          ),
        ))
      ],
    );
  }
}
