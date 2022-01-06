import 'package:app_client/pages/market/model/itemListItem.dart';
import 'package:app_client/pages/market/widgets/ornaments_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

/*
* 商城相关页面的卡片列表
*/
class CardList extends StatefulWidget {
  CardList({ Key? key}) : super(key: key);

  @override
  _CardListState createState() {
    return _CardListState();
  }
}

class _CardListState extends State<CardList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;


  late List<ItemListItem> _tmpListData;

  @override
  void initState() {

    // 模拟列表结果数据
    _tmpListData = [
      '匕首1',
      '手套',
      '步枪',
      '手枪',
      '冲锋枪',
      '重型枪',
      '探员',
      '武器箱',
      '印花',
      '其它'
    ].map((e) {
      final itemListItem = ItemListItem();
      itemListItem.title = e;
      itemListItem.listPicUrl = 'https://via.placeholder.com/160x90';
      itemListItem.retailPrice = 101;
      itemListItem.counterPrice = 101;
      return itemListItem;
    }).toList();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      margin: EdgeInsets.all(10),
      child: MasonryGridView.count(
        itemCount: _tmpListData.length,
        crossAxisCount: 2,
        //条目个数
        mainAxisSpacing: 5,
        //主轴间距
        crossAxisSpacing: 5,
        //交叉轴间距
        itemBuilder: (context, index) {
          return OrnamentsCard(item: _tmpListData[index]);
        },
      ),
    );
  }
}
