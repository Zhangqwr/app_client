import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_cover.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/getPriceShow.dart';
import 'package:flutter/material.dart';

/*
饰品卡片视图 
*/
class OrnamentsCard extends StatelessWidget {
  final MarketListItemModel item;
  final GestureTapCallback? onTap;

  // 求购卡片视图
  final bool? want;

  // 清理附加信息标记
  final bool? clean;

  const OrnamentsCard(
      {Key? key, required this.item, this.onTap, this.want, this.clean})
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
                fontSize: 24.customFit,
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
    List<Widget> widgetsLeft = [];
    List<Widget> widgetsRight = [];
    var price = (want == true
            ? item.base.localMaxWantedPrice
            : item.base.publicPrice) ??
        0;
    final currency =
        want == true ? item.base.currencyLocal : item.base.publicCurrency;

    /// 价格高于1000，取整
    if (price > 1000) {
      price = int.parse(price.toStringAsFixed(0));
    }

    widgetsLeft.add(GetPriceShowWidget(
      price: price,
      currency: currency,
      currencySize: 22,
      priceSize: 30,
    ));
    widgetsLeft.add(Gaps.hGap4);
    if (clean != true) {
      if (want == true) {
        // 求购卡片
        widgetsRight.addAll([
          IconFont(
            IconNames.icon_a_asktobuy_app,
            size: 9,
            color: '#999999',
          ),
          Text(
            ' ${formatNumberShow(item.base.wantedVolume)}',
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.color999,
              fontSize: 18.customFit,
            ),
          )
        ]);
      } else {
        // 售卖卡片
        // 折扣价格
        if (item.pricePercentageStr != null)
          widgetsLeft.add(Flexible(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.fromHex(item.pricePercentageColor),
                borderRadius: const BorderRadius.all(Radius.circular(3)),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
                vertical: 2,
              ),
              child: Text(
                '${item.pricePercentageStr}',
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  // decoration: TextDecoration.lineThrough,
                  color: AppColors.colorFFF,
                  fontSize: 16.customFit,
                ),
              ),
            ),
          ));
        widgetsRight.addAll([
          IconFont(
            IconNames.icon_amount_app,
            size: 9,
            color: '#999999',
          ),
          Text(
            ' ${formatNumberShow(item.base.sellVolume)}',
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.color999,
              fontSize: 18.customFit,
            ),
          )
        ]);
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
            child: Row(
          children: widgetsLeft,
        )),
        ...widgetsRight
      ],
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
