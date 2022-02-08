import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/abrasion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class Tick_listItem extends StatefulWidget {
  Tick_listItem({Key? key}) : super(key: key);

  @override
  _Tick_listItemState createState() => _Tick_listItemState();
}

class _Tick_listItemState extends State<Tick_listItem> {
  List bannerList = [
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '5089.81',
      'setPriceTicks': '+13.09%'
    },
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '50008.81',
      'setPriceTicks': '-13.09%'
    },
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '5089.81',
      'setPriceTicks': '+13.09%'
    },
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '50008.81',
      'setPriceTicks': '-13.09%'
    },
    {
      'exterior': "略有磨损",
      'iconUrl':
          "https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png",
      'marketHashName': "★ Karambit | Blue Steel (Minimal Wear)",
      'name': "AK-47 | X射线(久经沙场)",
      'priceSteam': '5089.81',
      'setPriceTicks': '+13.09%'
    }
  ];

  // 子类高亮索引
  int childIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: AlignedGridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: this.bannerList.length,
        crossAxisCount: 2,
        crossAxisSpacing: 9,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 10),
            decoration: new BoxDecoration(
              border: Border.all(
                color: childIndex == index
                    ? Color(0xFFFFBB34)
                    : Colors.transparent,
                width: 1,
              ),
              boxShadow: [BoxShadow(color: Color(0x1A000000), blurRadius: 2)],
              color: Colours.appBar_textColor,
              borderRadius: BorderRadius.all(Radius.circular(9.0)),
            ),
            child: InkWell(
              onTap: () {
                setState(() {
                  childIndex = index;
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      Container(
                        decoration: new BoxDecoration(
                          borderRadius: new BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                          image: new DecorationImage(
                            image:
                                new ExactAssetImage(Assets.images.itemBg.path),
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
                      // 外观
                      Positioned(
                        left: 4,
                        bottom: 5,
                        child: Container(
                          decoration: new BoxDecoration(
                            color: Colours.qualityColor,
                            borderRadius:
                                BorderRadius.all(Radius.circular(8.0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 5, right: 5, top: 1, bottom: 2),
                            child: Text(
                              this.bannerList[index]['exterior'],
                              style: TextStyle(
                                fontSize: 11,
                                color: Colours.appBar_textColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // 类别
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          child: Image.asset(
                            Assets.images.home.keepsake.path,
                            height: 21,
                          ),
                        ),
                      ),
                      // 品质
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconFont(
                          IconNames.icon_quality,
                          size: 13,
                          color: '#EA4A4B',
                        ),
                      )
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 7, right: 7, top: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '磨损：' + '0.32534936070442199707',
                                      style: TextStyle(
                                        color: Color(0xFF666666),
                                        fontSize: 6,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 6),
                                          child: Image.asset(
                                            Assets.images.printing.path,
                                            height: 9,
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 6),
                                          child: Image.asset(
                                            Assets.images.printing.path,
                                            height: 9,
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 6),
                                          child: Image.asset(
                                            Assets.images.printing.path,
                                            height: 9,
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 6),
                                          child: Image.asset(
                                            Assets.images.printing.path,
                                            height: 9,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              abrasion(),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 6, bottom: 5),
                          child: Text(
                            this.bannerList[index]['name'],
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(top: 1, bottom: 7, right: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '￥',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colours.titleFontWeightBold,
                                    ),
                                  ),
                                  Text(
                                    this.bannerList[index]['priceSteam'],
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              childIndex == index
                                  ? IconFont(
                                      IconNames.icon_select,
                                      size: 10,
                                      color: '#FFBB34',
                                    )
                                  : Text('')
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
