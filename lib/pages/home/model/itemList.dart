import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:dio/dio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// class ItemListModel extends ViewStateRefreshListModel<ItemList> {
//   @override
//   Future<List<ItemList>> loadData({int pageNum = 1}) async {
//     final api = getOpenapi().getMeApi();
//     Response<PageFollowMarket> resp =
//         await api.followMarketList(page: pageNum, size: 20);
//     if (resp.statusCode == 200 && resp.data!.code == 0) {
//       return resp.data!.items.asList();
//     }
//     return [];
//   }
// }

class ItemListPages extends StatefulWidget {
  ItemListPages({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

class _ItemListState extends State<ItemListPages> {
  // final ItemListModel model = ItemListModel();
  List bannerList = [
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '5089.81',
    },
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '5089.81',
    }
  ];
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
            AlignedGridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: this.bannerList.length,
              crossAxisCount: 2,
              crossAxisSpacing: 9,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(top: 10),
                  decoration: new BoxDecoration(
                    color: Colours.appBar_textColor,
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  child: InkWell(
                    onTap: () {
                      print('object');
                      NavigatorUtils.pushNamed(context, RouteName.detail);
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            Container(
                              margin: EdgeInsets.only(bottom: 8),
                              decoration: new BoxDecoration(
                                borderRadius: new BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                ),
                                image: new DecorationImage(
                                  image: new ExactAssetImage(
                                      Assets.images.home.headPic.path),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              height: 110,
                              alignment: Alignment.center,
                              child: Image.network(
                                this.bannerList[index]['iconUrl'],
                                height: 100,
                              ),
                            ),
                            Positioned(
                              left: 0,
                              bottom: 8,
                              child: Container(
                                decoration: new BoxDecoration(
                                  color: Colours.qualityColor,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 5, right: 5, top: 1, bottom: 1),
                                  child: Text(
                                    this.bannerList[index]['exterior'],
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colours.appBar_textColor,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 8),
                          child: Text(
                            this.bannerList[index]['name'],
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 6,
                            left: 8,
                            right: 8,
                            bottom: 8,
                          ),
                          child: Text(
                            '￥' + this.bannerList[index]['priceSteam'],
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
