import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/widgets/accessory.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';

/*
饰品卡片视图 
*/
class OrnamentsCard extends StatelessWidget {
  final MarketListItemModel item;
  final GestureTapCallback? onTap;
  final int? index;

  const OrnamentsCard({Key? key, required this.item, this.index, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    final double borderRadius = 8;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          // color: Colors.white, // 底色
          boxShadow: [
            BoxShadow(
              blurRadius: 10, //阴影范围
              spreadRadius: 0.1, //阴影浓度
              color: Colors.grey.withOpacity(0.2), //阴影颜色
            ),
          ],
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            decoration: BoxDecoration(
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
                    _buildItemInfo(),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /*
  固定在顶部的简介信息
  */
  _labCardDesc() {
    return Container(
      height: 20,
      margin: EdgeInsets.all(4),
      child: Text(
        '${item.base.name}',
      ),
    );
  }

  /*
  基础信息组件
  */
  _buildItemInfo() {
    return Container(
      margin: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(),
            child: Text(
              '${item.base.name}',
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: Colours.ADColor("#14191E"), fontSize: 12,
                  height: 1.1),
            ),
          ),
          SizedBox(height: 6),
          _buildPrice()
        ],
      ),
    );
  }

  /*
  价格组件
  */
  _buildPrice() {
    return
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '¥${item.retailPrice}',
              style: TextStyle(color: Colours.ADColor("#14191E"), fontWeight: fontWeightBold, fontSize: 14),
            ),
           Gaps.hGap8,
           if (item.pricePercentageStr != null)
             Flexible(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colours.ADColor(item.pricePercentageColor, alpha: 0.2),
                      borderRadius: BorderRadius.all(Radius.circular(2)),
                    ),
                    padding: EdgeInsets.all(3),
                    child: Text(
                      '${item.pricePercentageStr}',
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            // decoration: TextDecoration.lineThrough,
                            color: Colours.ADColor(item.pricePercentageColor),

                            fontSize: 7,
                            fontFamily: 'DINAlternateBold'),
                      ),
                  ),
                )
          ],
        );
  }

// _commondRate() {
//   return item!.goodCmtRate == null
//       ? Container()
//       : Container(
//     padding: EdgeInsets.symmetric(horizontal: 2),
//     decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           colors: [
//             Color(0xFFCF2524),
//             Color(0xFFFFA77E),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(8)),
//     child: Row(
//       children: [
//         Container(
//           padding: EdgeInsets.all(1),
//           decoration: BoxDecoration(
//             color: backWhite,
//             borderRadius: BorderRadius.circular(5),
//           ),
//           child: Image.asset(
//             'assets/images/zan.png',
//             width: 8,
//             height: 8,
//           ),
//         ),
//         Text(
//           '${item!.goodCmtRate}好评率',
//           style: num12White,
//         ),
//       ],
//     ),
//   );
// }

// _tags() {
//   var itemTagList = item!.itemTagList;
//   return itemTagList == null
//       ? Container()
//       : Row(
//     children: itemTagList
//         .map((e) => Container(
//       margin: EdgeInsets.only(left: 5),
//       padding: EdgeInsets.symmetric(horizontal: 3),
//       decoration: BoxDecoration(
//           color: backLightRed,
//           borderRadius: BorderRadius.circular(8)),
//       child: Text(
//         '${e.name}',
//         style: t12red,
//       ),
//     ))
//         .toList(),
//   );
// }
}
