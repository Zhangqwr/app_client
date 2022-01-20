import 'package:cs2go_app/pages/market/model/itemListItem.dart';
import 'package:cs2go_app/pages/market/model/recordListItem.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/pages/market/widgets/row_record_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

/*
* 商城相关页面的单行列表
*/
class RowList extends StatefulWidget {
  final String name;
  RowList({Key? key, required this.name}) : super(key: key);

  @override
  _RowListState createState() {
    return _RowListState();
  }
}

class _RowListState extends State<RowList> {
  late List<RecordListItem> _tmpListData;
  EasyRefreshController _controller = EasyRefreshController();

  @override
  void initState() {
    // 模拟列表结果数据
    _tmpListData = List.generate(50, (index) => RecordListItem());

    int index = 0;
    _tmpListData.forEach((element) {
      element.createTime = '2022.2.23 12:23';
      element.itemIcon = 'https://via.placeholder.com/160x90';
      element.itemName = 'AK-47 | 血腥运动（久经沙场）';
      element.unitPrice = 56.87;
      element.status = (index % 5)+1;
      element.totalNum = 22;
      element.finishNum = 2;
      index++;
    });
    super.initState();
    print("创建列表");
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding:EdgeInsets.only(top:10),
      child: Builder(
        builder: (BuildContext context) {
          return EasyRefresh(
            header:ClassicalHeader(
              extent:100,
              triggerDistance:100,
              alignment:Alignment.bottomCenter,
              refreshText: "下拉刷新",
              refreshReadyText: "松开后开始刷新",
              refreshingText: "正在刷新...",
              refreshedText: "刷新完成",
              bgColor: Colors.transparent,
              textColor: Colors.black87,
              infoText: '更新于 %T',
            ),
            footer: ClassicalFooter(
              loadText: "上拉加载更多",
              loadReadyText: "松开后开始加载",
              loadingText: "正在加载...",
              loadedText: "加载完成",
              noMoreText: "没有更多内容了",
              bgColor: Colors.transparent,
              textColor: Colors.black87,
              infoText: '更新于 %T',
            ),
            child:CustomScrollView(
              shrinkWrap:true,
              // 维持列表滚动状态的关键，name不能重复
              key: PageStorageKey<String>(widget.name),
              slivers: <Widget>[
                SliverOverlapInjector(
                  handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                      context),
                ),
                SliverMasonryGrid.count(
                  childCount: _tmpListData.length,
                  crossAxisCount: 1,
                  //条目个数
                  mainAxisSpacing: 5,
                  //主轴间距
                  crossAxisSpacing: 5,
                  //交叉轴间距
                  itemBuilder: (context, index) {
                    return RowRecordItem(item: _tmpListData[index]);
                  },
                ),
              ],
            ),
            onRefresh: () async{
              _controller.finishRefresh(success: true);
            },
            onLoad: () async {
              print('onLoad');
              _controller.finishLoad(success: true, noMore: false);
            },
          );
        },
      ),
    );
  }
}
