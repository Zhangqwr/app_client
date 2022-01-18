import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/constants/colors.dart';

class ItemList extends StatefulWidget {
  ItemList({Key? key}) : super(key: key);

  @override
  _ItemListState createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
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
            _buildSuggestions()
          ],
        ),
      ),
    );
  }

  // 精品推荐
  Widget _buildSuggestions() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 9.0,
      //垂直子Widget之间间距
      mainAxisSpacing: 9.0,
      //子Widget宽高比例
      childAspectRatio: 1 / 1.1,
      //一行的Widget数量
      crossAxisCount: 2,
      //子Widget列表
      children: getWidgetList(),
    );
  }

  List<Widget> getWidgetList() {
    return bannerList.map((item) => getItemContainer(item)).toList();
  }

  Widget getItemContainer(item) {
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
                      image:
                          new ExactAssetImage(Assets.images.home.headPic.path),
                      fit: BoxFit.fill,
                    ),
                  ),
                  height: 110,
                  alignment: Alignment.center,
                  child: Image.network(
                    item['iconUrl'],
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
                        item['exterior'],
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
                item['name'],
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
                '￥' + item['priceSteam'],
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
  }
}
