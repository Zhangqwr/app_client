// import 'package:cs2go_app/pages/detail/model/historicalTrend.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/pages/JewelryDetails/widgets/transactionHistory.dart';
import 'package:cs2go_app/pages/JewelryDetails/widgets/wantToBuy.dart';
import 'package:cs2go_app/pages/JewelryDetails/widgets/sell.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:openapi/openapi.dart';

class JewelryDetails extends StatefulWidget {
  final int itemId;

  JewelryDetails({Key? key, required this.itemId}) : super(key: key);

  @override
  _DetailState createState() => _DetailState();
}

class _DetailState extends State<JewelryDetails> {
  // _DetailState() {
  //   fetchDetailData();
  // }

  // fetchDetailData() async {
  //   final api = Openapi().getMarketApi();
  //   final Response<PackSteamItem> res =
  //       await api.marketItemDetail(marketDetail: {'itemId': widget.itemId});
  //   if (res.statusCode == 200 && res.data!.code == 0) {
  //     final data = res.data!;
  //     print(data);
  //   }
  // }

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

  final List<String> _tabContentList = [
    '出售',
    '求购',
    // '历史走势',
    '成交历史',
  ];

  final List _tabValues = [
    buildItemSell(),
    wantToBuy(),
    // historicalTrend(),
    transactionHistory(),
  ];

  late TabController _controller;

  // 子类高亮索引
  int childIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = TabController(
      length: _tabValues.length,
      vsync: ScrollableState(),
    );
    print('初始化详情');
    print('物品itemId：${widget.itemId}');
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
      body: _buildContentDetail(),
    );
  }

  Widget _buildContentDetail() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _itemDetails(),
        _itemQualityScreening(),
        // 分割线
        Divider(height: 26, thickness: 0.4),
        _itemWantToBuy(),
        // 分割线
        Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        // 选项卡
        _tabBar(),
        Expanded(
          flex: 1,
          child: _body(),
        ),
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
              borderRadius: new BorderRadius.all(Radius.circular(6)),
              image: new DecorationImage(
                image: new ExactAssetImage(Assets.images.itemBg.path),
                fit: BoxFit.fill,
              ),
            ),
            height: 88,
            width: 133,
            alignment: Alignment.center,
            child: Image.network(
              'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png',
              height: 87,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 11.0),
              child: Container(
                height: 83,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      child: Text(
                        'AK-47 | 血腥运动 (久经沙场)',
                        maxLines: 100,
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colours.titleFontWeightBold,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: RichText(
                        text: TextSpan(
                          text: '参考价：',
                          style: TextStyle(
                            color: Colours.color_graytext,
                            fontSize: 14.0,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: '¥2.10',
                              style: TextStyle(
                                color: Colours.inputIconColor,
                                fontSize: 16.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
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
                EdgeInsets.only(left: 12.0, right: 12.0, top: 2.0, bottom: 2.0),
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
                      fontSize: 14,
                      color: childIndex == index
                          ? Color(0xFF181723)
                          : Color(0xFF707478),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    '￥' + Quality[index]['price'],
                    style: TextStyle(
                      fontSize: 12,
                      color: childIndex == index
                          ? Color(0xFF181723)
                          : Color(0xFF707478),
                      fontWeight: FontWeight.w400,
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

  // 我要求购
  Widget _itemWantToBuy() {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 10),
                child: Column(
                  children: [
                    Text(
                      '114件',
                      style: TextStyle(
                          color: Colours.titleFontWeightBold,
                          fontSize: 15,
                          fontWeight: FontWeight.w400),
                    ),
                    Text('当前在售',
                        style:
                            TextStyle(color: Color(0xFF707478), fontSize: 10)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: SizedBox(
                  width: 0.5,
                  height: 35,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Color(0xFF716F70)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    Text('7件',
                        style: TextStyle(
                            color: Colours.titleFontWeightBold,
                            fontSize: 15,
                            fontWeight: FontWeight.w400)),
                    Text(
                      '当前求购',
                      style: TextStyle(color: Color(0xFF707478), fontSize: 10),
                    ),
                  ],
                ),
              )
            ],
          ),
          MaterialButton(
            color: Color(0xFFFFBB34),
            disabledElevation: 0,
            elevation: 0,
            height: 33.0,
            minWidth: 50,
            highlightElevation: 0,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            textColor: Colours.titleFontWeightBold,
            child: Text(
              '我要求购',
              style: TextStyle(
                fontSize: 13,
              ),
            ),
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.orderby);
            },
          ),
        ],
      ),
    );
  }

  // 选项卡
  Widget _tabBar() {
    return Theme(
      data: ThemeData(
        ///点击水波纹颜色
        splashColor: Color.fromRGBO(0, 0, 0, 0),
      ),
      child: Container(
        margin: EdgeInsets.only(top: 5, bottom: 6),
        child: TabBar(
          tabs: _tabContentList.map((f) {
            return Text(f);
          }).toList(),
          controller: _controller,
          // 选中下划线的颜色
          indicatorColor: Color(0xFFFFBB34),
          // 设置选中时的字体颜色
          labelColor: Colours.titleFontWeightBold,
          // 设置未选中时的字体样式
          unselectedLabelStyle: TextStyle(color: Color(0xFF64696E)),
          // 选中下划线的长度，label时跟文字内容长度一样，tab时跟一个Tab的长度一样
          indicatorSize: TabBarIndicatorSize.label,
          isScrollable: true,
          unselectedLabelColor: Colors.black,
          // 选中下划线的高度，值越大高度越高，默认为2
          indicatorWeight: 2.0,
        ),
      ),
    );
  }

  Widget _body() {
    return TabBarView(
      controller: _controller,
      children: _tabValues.map((value) {
        return Container(
          child: value,
        );
      }).toList(),
    );
  }
}
