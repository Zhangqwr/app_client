import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/historical_trend.dart';
import 'package:cs2go_app/pages/level_details/widgets/item_appearance.dart';
import 'package:cs2go_app/pages/level_details/widgets/sell.dart';
import 'package:cs2go_app/pages/level_details/widgets/transaction_history.dart';
import 'package:cs2go_app/pages/level_details/widgets/want_to_buy.dart';
import 'package:cs2go_app/pages/myself/follow_class.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/route_name.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_bar.dart';
import 'package:cs2go_app/widgets/custom_tab_bar/custom_tab_controller.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class LevelDetails extends StatefulWidget {
  final String marketHashName;

  const LevelDetails({
    Key? key,
    required this.marketHashName,
  }) : super(key: key);

  @override
  _LevelDetailState createState() => _LevelDetailState();
}

class _LevelDetailState extends State<LevelDetails>
    with SingleTickerProviderStateMixin {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  List<LowPriceOut>? appearanceList;

  final _tabContentList = [
    '出售',
    '求购',
    '历史走势',
    '成交历史',
  ];

  // 磨损度数据
  List<LowPriceOut> abrasion = [];

  SteamItem? detailItem;

  late String marketHashName;

  late CustomTabController _tabController;

  // 子类高亮索引
  int childIndex = 0;

  @override
  void initState() {
    super.initState();
    marketHashName = widget.marketHashName;
    _calculation = _initPageData();
    _tabController = CustomTabController(vsync: this, length: _tabContentList.length);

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
        if (detailItem != null)
          Consumer<FollowClassIdsModel>(
            builder: (BuildContext context, value, Widget? child) {
              bool hadFollow =
                  value.isFollowed(marketHashName: detailItem!.marketHashName);
              return IconButton(
                icon: IconFont(
                  hadFollow
                      ? IconNames.icon_a_stroke_21
                      : IconNames.icon_a_stroke_2,
                  size: 16,
                ),
                onPressed: () {
                  _changeCollectState(!hadFollow);
                },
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
    return FutureBuilder(
      future: _calculation,
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        Widget? body;
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          if (detailItem != null) {
            body = _buildContentDetail();
          } else {
            body = const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          }
        } else {
          if (snapshot.hasError || detailItem == null) {
            body = const Center(
              child: Text('页面初始化错误'),
            );
          } else {
            body = _buildContentDetail();
          }
        }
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
          body: body,
        );
      },
    );
  }

  Widget _buildContentDetail() {
    _tabController.enableSwitch = UserModel.isLogin();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 详细信息
        _itemDetails(),
        // 不同磨损度价格
        if (appearanceList != null)
          ItemAppearance(
              appearanceList: appearanceList!,
              marketHashName: marketHashName,
              callBack: (String item) {
                setState(() {
                  marketHashName = item;
                  _calculation = _initPageData();
                });
              }),
        // 分割线
        const Divider(height: 26, thickness: 0.4),
        // 在售数量、求购
        _itemWantToBuy(),
        // 分割线
        const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        // 选项卡
        CustomTabBar(
          onTap: (tab) {
            if (!UserModel.isLogin()) {
              NavigatorUtils.push(
                context,
                LoginRoute(),
              );
              return;
            }
          },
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
    if (detailItem == null){
      return const Text("没有更多数据");
    }

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        children: [
          // 物品图
          SizedBox(
              height: 88,
              width: 133,
              child: AccessorySimpleCover(
                url: detailItem!.showIconUrl,
                rarityColor: showRarityStrColor(detailItem?.rarity),
                borderRadius: const BorderRadius.all(
                  Radius.circular(6),
                ),
              )),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 11.0),
              child: SizedBox(
                height: 83,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${detailItem!.marketName}',
                      maxLines: 100,
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: AppColors.titleFontWeightBold,
                        fontWeight: FontWeight.w500,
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
                              text: '¥${detailItem!.referencePrice.toString()}',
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
                    marketHashName = abrasion[index].marketHashName!;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      abrasion[index].exterior ?? "-",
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
                      '${detailItem!.sellVolume.toString()}件',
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
                    Text('${detailItem!.wantedVolume.toString()}件',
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
                OrderbyRoute(marketHashName: detailItem!.marketHashName),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return TabBarView(
      physics: !UserModel.isLogin()
          ? const NeverScrollableScrollPhysics()
          : const AlwaysScrollableScrollPhysics(),
      controller: _tabController,
      children: [
        BuildItemSell(marketHashName: marketHashName),
        WantToBuy(itemId: detailItem!.id, marketHashName: marketHashName),
        const StockChartExample(),
        TransactionHistory(marketHashName: detailItem!.marketHashName),
      ],
    );
  }

  Future<void> _initPageData() async {
    // 物品详情
    final api = getOpenapi().getMarketApi();
    try {
      final Response<PackSteamItem> res =
          await api.marketItemDetail(marketHashName: marketHashName);
      if (res.statusCode == 200 && res.data!.code == 0) {
        final data = res.data!.data!;
        detailItem = data;
      }
    } catch (e) {
      Flog(e, mode: FLogMode.error);
    }

    try {
      final api = getOpenapi().getMarketApi();
      Response<PackListAppModelsSchemasMarketLowPriceOut> resp =
          await api.lowPrice(name: marketHashName);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        final data = resp.data!.data!.toList();
        setState(() {
          if (data.isNotEmpty) {
            appearanceList = data;
          } else {
            appearanceList = null;
          }
        });
      }
    } catch (e) {
      Flog(e, mode: FLogMode.error);
    }
  }

  /*
  改变收藏状态
   */
  void _changeCollectState(bool flag) async {
    // 这个判断一定要加，涉及到关注成功后的id添加
    String marketHashName = "";
    try {
      marketHashName = detailItem!.marketHashName!;
    } catch (e) {
      Flog(e);
    }
    GlobalStore.showLoading(context);
    try {
      final api = getOpenapi().getMeApi();
      final AddFollowClass addFollowClass = AddFollowClass((m) {
        m.marketHashName = marketHashName;
        m.action = flag ? 0 : 1;
      });
      Response<PackBool> resp =
          await api.followClass(addFollowClass: addFollowClass);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        if (resp.data?.data == true) {
          overallFollowClassIdsModel.uploadClassCollectState(
              marketHashName, flag);
        }
      } else {
        final showMsg = resp.data?.msg;
        if (showMsg != null) {
          toastInfo(showMsg);
        }
      }
    } catch (e) {
      toastInfo('请求失败，请稍后重试');
      Flog(e);
    }
    GlobalStore.hideLoading(context);
  }
}
