import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class ItemListPages extends StatefulWidget {
  ItemListPages({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

Future<List<MarketListItemModel>?> getMarketList() async {
  final api = getOpenapi().getMarketApi();
  try {
    Response<PageMarket> resp = await api.filterMarket();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      final result = resp.data!.items.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      return realResult;
    }
  } catch (e) {
    print(e);
  }

  return null;
}

class _ItemListState extends State<ItemListPages> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getMarketList(),
      builder: (BuildContext context,
          AsyncSnapshot<List<MarketListItemModel>?> snapshot) {
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            height: 200,
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            ),
          );
        } else {
          if (snapshot.hasError) {
            return Center(
              child: Text('页面初始化错误'),
            );
          } else {
            print(snapshot.data);
            return buildBody(context, snapshot.data);
          }
        }
      },
    );
  }

  Widget buildBody(BuildContext context, summery) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  '精选饰品',
                  style: TextStyle(
                    color: Colours.titleFontWeightBold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Expanded(
                  child: Text(''), // 中间用Expanded控件
                ),
                Text(
                  '更多',
                  style: TextStyle(
                    color: Colours.titleTitleBold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            // 物品列表
            summery == null || summery.length == 0
                ? Center(
                    child: Text('暂无数据'),
                  )
                : Container(
                    margin: EdgeInsets.only(top: 10),
                    child: AlignedGridView.count(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: summery.length,
                      // 一行的个数
                      crossAxisCount: 2,
                      // 物品之间的距离
                      crossAxisSpacing: 10,
                      // 物品底部的距离
                      mainAxisSpacing: 10,
                      itemBuilder: (context, index) {
                        MarketListItemModel item = summery[index];
                        return buildMarket(context, item);
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Widget buildMarket(BuildContext context, MarketListItemModel item) {
    return OrnamentsCard(
      item: item,
      onTap: () {
        NavigatorUtils.push(
          context,
          JewelryDetailsRoute(
            itemId: item.base.id,
            name: item.base.name.toString(),
            exterior: item.base.exterior.toString(),
            marketHashName: item.base.marketHashName.toString(),
          ),
        );
      },
    );
  }
}
