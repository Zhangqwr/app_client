import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/num.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/utils/radius_shadow_util.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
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
    const double borderRadius = 8;
    return GestureDetector(
      onTap: onTap,
      child: nestCircleGreyShadow(
          borderRadius: borderRadius,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white, // 底色
            ),
            child: Stack(
              children: [
                Column(
                  children: <Widget>[
                    // 封面组件
                    AccessoryCover(
                      data: item,
                    ),
                    // 标题、价格内容显示
                    _buildItemInfo(context),
                  ],
                )
              ],
            ),
          )),
    );
  }

  /*
  基础信息组件
  */
  Widget _buildItemInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(),
            child: Text(
              '${item.base.marketName}',
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: AppColors.fromHex("#14191E"),
                  fontSize: 12,
                  height: 1.1),
            ),
          ),
          const SizedBox(height: 6),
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
        RichText(
          text: TextSpan(
            style:
            const TextStyle(fontSize: 9, color: AppColors.primaryYellow),
            children: [
              TextSpan(
                text: defaultUserModel.currencySymbol,
              ),
              TextSpan(
                text: '${item.base.minSellPrice ?? 0}',
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: fontWeightBold),
              ),
            ],
          ),
        ),
        Gaps.hGap8,
        // 价格百分比，暂时不需要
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
                    fontSize: 7,
                    fontFamily: 'DINAlternateBold'),
              ),
            ),
          ),
        // Expanded(child: Container()),
        Flexible(
            child: Text(
          '${item.base.sellVolume ?? 0}${S.of(context).currentSellingNum}',
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFF999999),
            fontSize: 9,
          ),
        ))
      ],
    );
  }
}
