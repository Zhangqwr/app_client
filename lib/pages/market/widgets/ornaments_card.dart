import 'package:app_client/constants/colors.dart';
import 'package:app_client/pages/market/model/itemListItem.dart';
import 'package:app_client/widgets/net_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/*
饰品卡片视图 
*/
class OrnamentsCard extends StatelessWidget {
  final ItemListItem? item;
  final int? index;

  const OrnamentsCard({Key? key, this.item, this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    Widget widget = Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Stack(
        children: [
          Column(
            children: <Widget>[
              AspectRatio(
                aspectRatio: 16.0 / 9.0,
                child: NetImage(
                  imageUrl: item!.listPicUrl,
                ),
              ),
              _buildItemInfo(),
            ],
          ),
          _labCardDesc()
        ],
      ),
    );
    return widget;
  }

  /*
  固定在顶部的简介信息
  */
  _labCardDesc() {
    return Container(
      height: 20,
      margin: EdgeInsets.all(4),
      child: Text(
        '${item!.title}',
      ),
    );
  }

  /*
  基础信息组件
  */
  _buildItemInfo() {
    return Container(
      margin: EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 10),
            decoration: BoxDecoration(),
            child: Text(
              '${item!.title}kl加大进口量斯柯达积分可点击开发及的课九分裤',
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  height: 1.1,
                  fontWeight: FontWeight.bold),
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '¥${item!.retailPrice}',
              style: TextStyle(color: Colors.red),
            ),
            (item!.counterPrice == item!.retailPrice || item!.counterPrice == 0)
                ? Container()
                : Text(
                    '¥${item!.counterPrice}',
                    style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colours.color_graytext,
                        backgroundColor: Colors.blue,
                        fontSize: 14,
                        fontFamily: 'DINAlternateBold'),
                  )
          ],
        ),
        Expanded(
          child: Container(
            // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            // decoration: BoxDecoration(
            //   color: Colors.red,
            //   borderRadius: BorderRadius.circular(15),
            //   gradient: LinearGradient(
            //     begin: Alignment.centerLeft,
            //     end: Alignment.centerRight,
            //     colors: [
            //       Color(0xFFFE5555),
            //       Color(0xFFCF2524),
            //     ],
            //   ),
            // ),
            child: Text(
              '999+件在售',
              softWrap: false,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12),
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
