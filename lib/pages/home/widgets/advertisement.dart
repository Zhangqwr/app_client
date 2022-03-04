import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AdvertisementPage extends StatefulWidget {
  AdvertisementPage({Key? key}) : super(key: key);

  @override
  State<AdvertisementPage> createState() => _AdvertisementPageState();
}

class _AdvertisementPageState extends State<AdvertisementPage> {
  List bannerList = [
    {
      'name': '饰品目录',
      'icon': Assets.images.home.catalogue.path,
      'textColor': Color(0xFF0080F8),
      'backgroundColor': Color(0x260080F8),
      'url': 'https://www.baidu.com'
    },
    {
      'name': '热门推荐',
      'icon': Assets.images.home.recommend.path,
      'textColor': Color(0xFFFF8F36),
      'backgroundColor': Color(0x26FF8F36),
      'url': 'https://www.baidu.com'
    }
  ];

  List advertisement = [
    {
      'title': '注册送券',
      'dartTitle': '领50元优惠券',
      'images': Assets.images.home.register.path,
      'url': 'https://www.baidu.com'
    },
    {
      'title': '邀好友下单',
      'dartTitle': '领取饰品礼包',
      'images': Assets.images.home.gift.path,
      'url': 'https://www.baidu.com'
    },
    {
      'title': '卖家榜单',
      'dartTitle': '每月实时更新',
      'images': Assets.images.home.poundList.path,
      'url': 'https://www.baidu.com'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [_buildBannerView(), _buildAdvertisementView()],
      ),
    );
  }

  // 推荐位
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
        child: InkWell(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Image.asset(
                  item['icon'],
                  width: 45,
                  height: 45,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 6, right: 10),
                child: Text(
                  item['name'],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item['textColor'],
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          onTap: () {
            launch(item['url']);
          },
        ));
  }

  // 广告推荐位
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
      child: InkWell(
        child: Padding(
          padding: const EdgeInsets.all(7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item['title'],
                style: TextStyle(
                  color: Colours.titleFontWeightBold,
                  fontSize: 16,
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
              Expanded(
                child: Text(''),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    item['images'],
                    width: 75,
                  ),
                ],
              ),
            ],
          ),
        ),
        onTap: () {
          launch(item['url']);
        },
      ),
    );
  }
}
