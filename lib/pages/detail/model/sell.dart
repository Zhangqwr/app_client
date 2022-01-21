import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/widgets/abrasion.dart';
import 'package:flutter/material.dart';

class buildItemSell extends StatefulWidget {
  buildItemSell({Key? key}) : super(key: key);

  @override
  _buildItemSellState createState() => _buildItemSellState();
}

class _buildItemSellState extends State<buildItemSell> {
  final List list = [
    {
      'img':
          'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
      'price': '10.99',
      'sellerName': '一定很有钱吧',
      'sellerAvatar':
          'https://vsn-test.oss-cn-hangzhou.aliyuncs.com/headicon/2021101116211447477445421961216.jpg'
    },
    {
      'img':
          'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
      'price': '10.99',
      'sellerName': '一定很有钱吧',
      'sellerAvatar':
          'https://vsn-test.oss-cn-hangzhou.aliyuncs.com/headicon/2021101116211447477445421961216.jpg'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.all(10.0),
      reverse: false,
      primary: true,
      shrinkWrap: true,
      itemCount: list.length,
      cacheExtent: 30.0,
      physics: new ClampingScrollPhysics(),
      itemBuilder: (context, i) => new Container(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: [
                    Container(
                      decoration: new BoxDecoration(
                        borderRadius: new BorderRadius.all(Radius.circular(6)),
                        image: new DecorationImage(
                          image: new ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 74,
                      width: 103,
                      alignment: Alignment.center,
                      child: Image.network(
                        list[i]['img'],
                        height: 60,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              '￥' + list[i]['price'],
                              style: TextStyle(
                                color: Color(0xFFFFBB34),
                                fontSize: 17,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(150),
                                  ),
                                  image: DecorationImage(
                                    // FileImage 本地图片   、NetworkImage 网络  、AssetImage资源
                                    image: NetworkImage(
                                      list[i]['sellerAvatar'],
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Text('低价好货小卖铺'),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
                MaterialButton(
                  color: Color(0xFFFFBB34),
                  disabledElevation: 0,
                  elevation: 0,
                  height: 30.0,
                  minWidth: 50,
                  highlightElevation: 0,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  textColor: Colours.titleFontWeightBold,
                  child: Text(
                    '购买',
                    style: TextStyle(
                      fontSize: 13,
                    ),
                  ),
                  onPressed: () {
                    // NavigatorUtils.pushNamed(context, RouteName.orderby);
                  },
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            '磨损：' + '0.32534936070442199707',
                            style: TextStyle(
                              color: Color(0xFF666666),
                              fontSize: 10,
                            ),
                          ),
                        ),
                        abrasion(),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            children: [
                              Image.asset(
                                Assets.images.printing.path,
                                height: 18,
                              ),
                              Text(
                                '100%',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 10,
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            children: [
                              Image.asset(
                                Assets.images.printing.path,
                                height: 18,
                              ),
                              Text(
                                '100%',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 10,
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            children: [
                              Image.asset(
                                Assets.images.printing.path,
                                height: 18,
                              ),
                              Text(
                                '100%',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 10,
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Column(
                            children: [
                              Image.asset(
                                Assets.images.printing.path,
                                height: 18,
                              ),
                              Text(
                                '100%',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 10,
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            // 分割线
            Divider(height: 26, thickness: 0.4),
          ],
        ),
      ),
    );
  }
}
