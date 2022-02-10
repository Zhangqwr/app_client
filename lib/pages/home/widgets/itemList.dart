import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:cs2go_app/pages/market/widgets/ornaments_card.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class ItemListPages extends StatefulWidget {
  ItemListPages({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

class _ItemListState extends State<ItemListPages> {
  List bannerList = [];

  _ItemListState() {
    fetchListData();
  }

  fetchListData() async {
    final testApi = getOpenapi().getTestApi();
    final Response<PackListAbcMarket> res =
        await testApi.marketApiTestMarketGet();
    if (res.statusCode == 200 && res.data!.code == 0) {
      final result = res.data!.data!.asList();
      List<MarketListItemModel> realResult =
          result.map((e) => MarketListItemModel(e)).toList();
      setState(() {
        bannerList = realResult;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
            bannerList.length > 0
                ? Container(
                    margin: EdgeInsets.only(top: 10),
                    child: AlignedGridView.count(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: bannerList.length,
                      // 一行的个数
                      crossAxisCount: 2,
                      // 物品之间的距离
                      crossAxisSpacing: 10,
                      // 物品底部的距离
                      mainAxisSpacing: 10,
                      itemBuilder: (context, index) {
                        MarketListItemModel item = bannerList[index];
                        return buildMarket(context, item);
                      },
                    ),
                  )
                : Text('暂无数据')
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
            marketHashName: item.base.marketHashName.toString(),
          ),
        );
      },
    );
  }
}
