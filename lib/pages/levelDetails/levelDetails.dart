// import 'package:cs2go_app/pages/detail/model/historicalTrend.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/historicalTrend.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/sell.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/transactionHistory.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/wantToBuy.dart';
import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class LevelDetails extends StatefulWidget {
  final String marketHashName;
  final int itemId;

  const LevelDetails({
    Key? key,
    required this.marketHashName,
    required this.itemId,
  }) : super(key: key);

  @override
  _LevelDetailState createState() => _LevelDetailState();
}

class _LevelDetailState extends State<LevelDetails>
    with SingleTickerProviderStateMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  final _tabContentList = [
    '出售',
    '求购',
    '历史走势',
    '成交历史',
  ];

  // 磨损度数据
  List<LowPriceOut> abrasion = [];

  late SteamItem detailItem;

  late String marketHashName;

  late int itemId;

  late TabController _tabController;

  // 子类高亮索引
  int childIndex = 0;

  @override
  void initState() {
    super.initState();
    marketHashName = widget.marketHashName;
    itemId = widget.itemId;
    _calculation = _initPageData();
    _tabController = TabController(vsync: this, length: _tabContentList.length);

    // 刷新收藏的饰品列表
    overallFollowClassModel.refresh();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // 收藏 、 使用帮助
  Widget _builderWithValue(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Consumer<FollowClassModel>(
          builder: (BuildContext context, value, Widget? child) {
            bool hadFollow = value.isFollowed(itemId: itemId);
            return IconButton(
              icon: IconFont(
                hadFollow
                    ? IconNames.icon_a_stroke_21
                    : IconNames.icon_a_stroke_2,
                size: 16,
              ),
              onPressed: _changeCollectState,
            );
          },
        ),
        SizedBox(
          // width: 35,
          // height: 35,
          child: IconButton(
            icon: IconFont(
              IconNames.icon_bianzu,
              size: 16,
            ),
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.helpCenter);
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBarTextColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarTextColor,
        elevation: 0,
        title: const Text('饰品详情'),
        centerTitle: true,
        actions: [
          _builderWithValue(context),
        ],
      ),
      body: FutureBuilder(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return const Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return _buildContentDetail();
            }
          }
        },
      ),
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
        const Divider(height: 26, thickness: 0.4),
        _itemWantToBuy(),
        // 分割线
        const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        // 选项卡
        CustomTabBar(
          labelStyle:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 13),
          isScrollable: true,
          controller: _tabController,
          tabs: _tabContentList.map((e) => Tab(text: e)).toList(),
        ),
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
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(const Radius.circular(6)),
              image: DecorationImage(
                image: ExactAssetImage(Assets.images.itemBg.path),
                fit: BoxFit.fill,
              ),
            ),
            height: 88,
            width: 133,
            alignment: Alignment.center,
            child: NetImage(
              height: 87,
              url: SteamUtils.buildImage(
                withToken: detailItem.showIconUrl,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 11.0),
              child: SizedBox(
                height: 83,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      child: Text(
                        '${detailItem.marketName}',
                        maxLines: 100,
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: AppColors.titleFontWeightBold,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: RichText(
                        text: TextSpan(
                          text: '参考价：',
                          style: const TextStyle(
                            color: AppColors.grayText,
                            fontSize: 14.0,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: '¥${detailItem.referencePrice.toString()}',
                              style: const TextStyle(
                                color: AppColors.inputIconColor,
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
    if (abrasion.isNotEmpty) {
      return Container(
        height: 50,
        margin: const EdgeInsets.only(left: 15),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: abrasion.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: childIndex == index
                    ? const Color(0xFFFFBB34)
                    : const Color(0xFFF3F4F4),
                borderRadius: const BorderRadius.all(Radius.circular(3.0)),
              ),
              margin: const EdgeInsets.only(right: 12.0),
              padding: const EdgeInsets.only(
                  left: 12.0, right: 12.0, top: 2.0, bottom: 2.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    childIndex = index;
                    itemId = abrasion[index].itemId;
                    marketHashName = abrasion[index].marketHashName;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      abrasion[index].exterior,
                      style: TextStyle(
                        fontSize: 14,
                        color: childIndex == index
                            ? const Color(0xFF181723)
                            : const Color(0xFF707478),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      '￥' + abrasion[index].lowPrice.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        color: childIndex == index
                            ? const Color(0xFF181723)
                            : const Color(0xFF707478),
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
    } else {
      return Container(height: 0.1);
    }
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
                      '${detailItem.sellVolume.toString()}件',
                      style: const TextStyle(
                          color: AppColors.titleFontWeightBold,
                          fontSize: 15,
                          fontWeight: FontWeight.w400),
                    ),
                    const Text('当前在售',
                        style:
                            TextStyle(color: Color(0xFF707478), fontSize: 10)),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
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
                    Text('${detailItem.wantedVolume.toString()}件',
                        style: const TextStyle(
                            color: AppColors.titleFontWeightBold,
                            fontSize: 15,
                            fontWeight: FontWeight.w400)),
                    const Text(
                      '当前求购',
                      style: TextStyle(color: Color(0xFF707478), fontSize: 10),
                    ),
                  ],
                ),
              )
            ],
          ),
          YellowButtonWidget(
            text: '我要求购',
            width: 35,
            height: 35,
            onPressed: () {
              NavigatorUtils.push(
                context,
                OrderbyRoute(itemId: itemId),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return TabBarView(
      controller: _tabController,
      children: [
        buildItemSell(marketHashName: marketHashName),
        wantToBuy(itemId: itemId, marketHashName: marketHashName),
        const historicalTrend(),
        transactionHistory(itemId: itemId),
      ],
    );
  }

  Future<void> _initPageData() async {
    // 物品详情
    final api = getOpenapi().getMarketApi();
    try {
      final Response<PackSteamItem> res =
          await api.marketItemDetail(itemId: itemId);
      if (res.statusCode == 200 && res.data!.code == 0) {
        final data = res.data!.data!;
        detailItem = data;
        itemId = detailItem.id;
      }
    } catch (e) {
      Flog(e);
    }

    // 磨损度
    final Response<PackListAppModelsSchemasMarketLowPriceOut> res2 =
        await api.lowPrice(name: marketHashName);
    if (res2.statusCode == 200 && res2.data!.code == 0) {
      final data = res2.data!.data;
      abrasion = data!.asList();
      for (var i = 0; i < abrasion.length; i++) {
        if (marketHashName == abrasion[i].marketHashName) {
          setState(() {
            childIndex = i;
          });
        }
      }
    }
  }

  /*
  改变收藏状态
   */
  void _changeCollectState() async {
    GlobalStore.showLoading(context);
    final api = getOpenapi().getMeApi();
    final AddFollowClass addFollowClass = AddFollowClass((m) {
      m.itemId = itemId;
    });
    try {
      Response<PackFollowClass> resp =
          await api.followClass(addFollowClass: addFollowClass);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        Flog('执行完收藏操作');
      }
    } catch (e) {
      Flog(e);
    }
    GlobalStore.hideLoading(context);
  }
}
