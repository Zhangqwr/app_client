import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/home/model/Item.dart';
import 'package:cs2go_app/pages/market/model/market_list_item_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';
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
                ? ListItem(listItem: bannerList)
                : Text('暂无数据')
          ],
        ),
      ),
    );
  }
}
