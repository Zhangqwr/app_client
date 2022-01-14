import 'package:cs2go_app/constants/GradientBackground.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/widgets/search.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  List bannerList = [
    {
      'name': '饰品目录',
      'textColor': Color(0xFF0080F8),
      'backgroundColor': Color(0x260080F8),
    },
    {
      'name': '热门推荐',
      'textColor': Color(0xFFFF8F36),
      'backgroundColor': Color(0x26FF8F36),
    }
  ];

  List advertisement = [
    {
      'title': '注册送券',
      'dartTitle': '领50元优惠券',
    },
    {
      'title': '邀好友下单',
      'dartTitle': '领取饰品礼包',
    },
    {
      'title': '卖家榜单',
      'dartTitle': '每月实时更新',
    }
  ];

  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    print('初始化首页');
  }

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('首页'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.myMessages);
            },
            icon: Badge(
              // position: BadgePosition.topEnd(top: 1, end: 1),
              badgeContent: Text(
                '3',
                style: TextStyle(color: Colors.white),
              ),
              child: IconButton(
                icon:IconFont(IconNames.icon_news),
                onPressed: () {
                  print('消息');
                },
              ),
            ),
          ),
        ],
      ),
      body: _buildContentView(),
    );
  }

  Widget _buildContentView() {
    return Column(
      children: [
        // 搜索
        SearchPage(),
        // 轮播图
        // _buildSwiperView()
        // 推荐位
        _buildBannerView(),
        // 广告推荐位
        _buildAdvertisementView()
      ],
    );
  }

  Widget _buildBannerView() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      //水平子Widget之间间距
      crossAxisSpacing: 10.0,
      //垂直子Widget之间间距
      mainAxisSpacing: 10.0,
      //GridView内边距
      padding: EdgeInsets.all(15.0),
      //一行的Widget数量
      crossAxisCount: 2,
      //子Widget宽高比例
      childAspectRatio: 3 / 1,
      //子Widget列表
      children: getWidgetList(),
    );
  }

  List<Widget> getWidgetList() {
    return bannerList.map((item) => getItemContainer(item)).toList();
  }

  Widget getItemContainer(item) {
    return Container(
      decoration: new BoxDecoration(
        color: item['backgroundColor'],
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_sharp,
            color: Colours.inputIconColor,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18),
            child: Text(
              item['name'],
              style: TextStyle(
                color: item['textColor'],
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvertisementView() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      //水平子Widget之间间距
      crossAxisSpacing: 10.0,
      //垂直子Widget之间间距
      mainAxisSpacing: 10.0,
      //GridView内边距
      padding: EdgeInsets.only(left: 15, right: 15, bottom: 15),
      //一行的Widget数量
      crossAxisCount: 3,
      //子Widget宽高比例
      childAspectRatio: 1 / 1,
      //子Widget列表
      children: getAdvertisementList(),
    );
  }

  List<Widget> getAdvertisementList() {
    return advertisement.map((item) => getItemAdvertisement(item)).toList();
  }

  Widget getItemAdvertisement(item) {
    return Container(
      decoration: new BoxDecoration(
        color: Colours.appBar_textColor,
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item['title'],
              style: TextStyle(
                color: Colours.titleFontWeightBold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              item['dartTitle'],
              style: TextStyle(
                color: Colours.titleFontWeightBold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  // ignore: todo
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
