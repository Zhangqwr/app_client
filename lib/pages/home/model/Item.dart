import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ListItem extends StatefulWidget {
  ListItem({Key? key, this.listItem}) : super(key: key);
  final listItem;

  @override
  _ListItemState createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: AlignedGridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: widget.listItem.length,
        // 一行的个数
        crossAxisCount: 2,
        // 物品之间的距离
        crossAxisSpacing: 10,
        // 物品底部的距离
        mainAxisSpacing: 10,
        itemBuilder: (context, index) {
          MarketListItemModel item = widget.listItem[index];
          return buildMarket(context, item);
        },
      ),
    );
  }

  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        NavigatorUtils.push(context, JewelryDetailsRoute(itemId: 1));
      },
    );
  }
}
