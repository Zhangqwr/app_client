import 'package:cs2go_app/pages/market/model/goods_filter_sort.dart';
import 'package:cs2go_app/pages/market/model/itemListItem.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

/*
* 商城相关页面的卡片列表
*/
class CardList extends StatefulWidget {
  final GoodsFilterSort item;
  CardList({Key? key, required this.item}) : super(key: key);

  @override
  _CardListState createState() {
    return _CardListState();
  }
}

class _CardListState extends State<CardList> {
  late List<ItemListItem> _tmpListData;

  @override
  void initState() {
    // 模拟列表结果数据
    _tmpListData = [
      '匕首',
      '手套',
      '步枪',
      '手枪',
      '冲锋枪',
      '重型枪',
      '探员',
      '武器箱',
      '印花',
      '其它',
      '匕首1',
      '手套1',
      '步枪1',
      '手枪1',
      '冲锋枪1',
      '重型枪1',
      '探员1',
      '武器箱1',
      '印花1',
      '其它1'
    ].map((e) {
      final itemListItem = ItemListItem();
      itemListItem.title = e;
      itemListItem.listPicUrl = 'https://via.placeholder.com/160x90';
      itemListItem.retailPrice = 101;
      itemListItem.counterPrice = 101;
      return itemListItem;
    }).toList();
    super.initState();
    print("创建卡片列表");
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
      child: Builder(
        builder: (BuildContext context) {
          return CustomScrollView(
            // 维持列表滚动状态的关键，name不能重复
            key: PageStorageKey<String>(widget.item.title),
            slivers: <Widget>[
              SliverOverlapInjector(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                    context),
              ),
              SliverMasonryGrid.count(
                childCount: _tmpListData.length,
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
            ],
          );
        },
      ),
    );
  }
}
