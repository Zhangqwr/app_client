import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';

/*
饰品卡片单行视图
*/
class OrnamentsSingleCard extends StatelessWidget {
  final MarketListItemModel item;
  final int flag;
  final GestureTapCallback? onTap;

  // 求购卡片视图
  final bool? want;

  const OrnamentsSingleCard(
      {Key? key, required this.item, required this.flag, this.onTap, this.want})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    const double borderRadius = 4;
    return CustomGestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // 封面组件
                Expanded(
                  flex: 1,
                  child: AccessorySimpleCover(
                    url: item.cover,
                    appId: item.appId,
                    rarityColor: showRarityStrColor(item.rarityColorStr),
                    aspectRatio: AccessoryImageDimens.ratio_w340,
                  ),
                ),
                // 标题、价格内容显示
                Expanded(flex: 2, child: _buildItemInfo(context)),
              ]),
        ),
      ),
    );
  }

  /*
  基础信息组件
  */
  Widget _buildItemInfo(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, top: 10, left: 10),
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
        price: item.base.localMinSellPrice, currency: item.base.currencyLocal));
    widgets.add(Gaps.hGap8);
    // 趋势标记（-3 -2 -1 1 2 3）
    // -3: 24h降幅40%以上
    // -2: 24h降幅20%以上
    // -1: 24h降幅5%以上
    //  1: 24h销售2件以上/涨幅5%以上
    //  2: 24h销售5件以上/涨幅20%以上
    //  3: 24h销售10件以上/涨幅40%以上

    // flag：0、1: 看销量 2、3：看价格百分比
    int trendFlag = 1;
    if ((flag == 0 || flag == 1) && item.base.hotOrder != null) {
      if (item.base.hotOrder! > 10) {
        trendFlag = 3;
      } else if (item.base.hotOrder! > 5) {
        trendFlag = 2;
      } else if (item.base.hotOrder! > 2) {
        trendFlag = 1;
      } else {
        trendFlag = 0;
      }
    }

    if ((flag == 2 || flag == 3) && item.base.increaseOrder != null) {
      if (item.base.increaseOrder! > 4000) {
        trendFlag = 3;
      } else if (item.base.increaseOrder! > 2000) {
        trendFlag = 2;
      } else if (item.base.increaseOrder! > 500) {
        trendFlag = 1;
      } else if (item.base.increaseOrder! > -500) {
        trendFlag = 0;
      } else if (item.base.increaseOrder! > -2000) {
        trendFlag = -1;
      } else if (item.base.increaseOrder! > -4000) {
        trendFlag = -2;
      } else {
        trendFlag = -3;
      }
    }
    List<Widget> trendingIcons = [];
    if (trendFlag < 0) {
      for (int i = 0; i < 0 - trendFlag; i++) {
        trendingIcons.add(IconFont(
          IconNames.icon_decline,
          color: '#F43040',
          size: 9,
        ));
      }
    } else if (trendFlag > 0) {
      for (int i = 0; i < trendFlag; i++) {
        trendingIcons.add(
          IconFont(
            IconNames.icon_rise_icon,
            color: '#30AF50',
            size: 9,
          ),
        );
      }
    }
    widgets.add(Flexible(
        child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: trendingIcons,
    )));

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
