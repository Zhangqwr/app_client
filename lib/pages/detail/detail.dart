import 'package:flutter/material.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/constants/colors.dart';

class Detail extends StatefulWidget {
  Detail({Key? key}) : super(key: key);

  @override
  _DetailState createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  List Quality = [
    {
      'exterior': '崭新出厂',
      'price': '8.29',
    },
    {
      'exterior': '略有磨损',
      'price': '10.29',
    },
    {
      'exterior': '久经沙场',
      'price': '18.29',
    },
    {
      'exterior': '破损不堪',
      'price': '20.29',
    },
    {
      'exterior': '战痕累累',
      'price': '144.28',
    }
  ];

  // 子类高亮索引
  int childIndex = 0;

  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    print('初始化详情');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.appBar_textColor,
      appBar: AppBar(
        backgroundColor: Colours.appBar_textColor,
        elevation: 0,
        title: Text('饰品详情'),
        centerTitle: true,
      ),
      body: new SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: _buildContentDetail(),
      ),
    );
  }

  Widget _buildContentDetail() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _itemDetails(),
        _itemQualityScreening(),
      ],
    );
  }

  // 物品图、name、参考价格
  Widget _itemDetails() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        children: [
          // 物品图
          Container(
            decoration: new BoxDecoration(
              borderRadius: new BorderRadius.all(Radius.circular(8)),
              image: new DecorationImage(
                image: new ExactAssetImage(Assets.images.home.headPic.path),
                fit: BoxFit.fill,
              ),
            ),
            height: 95,
            width: 133,
            alignment: Alignment.center,
            child: Image.network(
              'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
              height: 97,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 11.0),
            child: Container(
              height: 76,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 210,
                    child: Text(
                      'AK-47 | 血腥运动 (久经沙场)',
                      maxLines: 100,
                      style: TextStyle(
                        fontSize: 16.0,
                        color: Colours.titleFontWeightBold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '参考价：',
                      style: TextStyle(
                        color: Colours.color_graytext,
                        fontSize: 16.0,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: '¥2.10',
                          style: TextStyle(
                            color: Colours.inputIconColor,
                            fontSize: 17.0,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // 品质筛选
  Widget _itemQualityScreening() {
    return Container(
      height: 50,
      margin: EdgeInsets.only(left: 15),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Quality.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: new BoxDecoration(
              color:
                  childIndex == index ? Color(0xFFFFBB34) : Color(0xFFF3F4F4),
              borderRadius: BorderRadius.all(Radius.circular(3.0)),
            ),
            margin: EdgeInsets.only(right: 12.0),
            padding:
                EdgeInsets.only(left: 13.0, right: 13.0, top: 4.0, bottom: 3.0),
            child: InkWell(
              onTap: () {
                setState(() {
                  childIndex = index;
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Quality[index]['exterior'],
                    style: TextStyle(
                      color: childIndex == index
                          ? Color(0xFF181723)
                          : Color(0xFF707478),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '￥' + Quality[index]['price'],
                    style: TextStyle(
                      fontSize: 13,
                      color: childIndex == index
                          ? Color(0xFF181723)
                          : Color(0xFF707478),
                      fontWeight: FontWeight.w500,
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
