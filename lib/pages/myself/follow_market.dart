import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
关注单品的Model（需要在本地全局保持最新数据）
 */
class FollowMarketIdsModel extends ViewStateRefreshListModel<int> {
  @override
  Future<List<int>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PackListInt> resp = await api.followMarketIdList();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!.asList();
    }
    return [];
  }

  /*
  单品是否收藏
   */
  bool isFollowed({int? marketId}) {
    if (marketId == null || marketId == 0) {
      return false;
    }
    bool hadFollow = list.contains(marketId);
    return hadFollow;
  }

  /*
  更新单个物品的收藏状态
   */
  void uploadMarketCollectState(int? marketId, bool flag) {
    if (marketId == null || marketId == 0) {
      return;
    }
    var lastedSet = list.toSet();
    if (flag) {
      lastedSet.add(marketId);
    } else {
      lastedSet.remove(marketId);
    }
    list = lastedSet.toList();
    notifyListeners();
  }

  /*
  自定义刷新方法
  init 是否页面初始化时调用的（如果不延时，在initState里调用，会出现错误：setState() or markNeedsBuild() called during build.）
   */
  void customRefresh({bool init = false}) {
    Future.delayed(Duration(milliseconds: init == true ? 100 : 0), () {
      refresh();
    });
  }
}

/*
关注单品列表详情的Model
 */
class FollowMarketModel extends ViewStateRefreshListModel<FollowMarket> {
  /// 搜索关键字
  String? keyword;

  @override
  Future<List<FollowMarket>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PageFollowMarket> resp = await api.followMarketList(
        page: pageNum, size: pageSize, keyword: keyword);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// 关注单品列表页
class FollowMarketPage extends StatefulWidget {
  const FollowMarketPage({Key? key}) : super(key: key);

  @override
  _FollowMarketPageState createState() => _FollowMarketPageState();
}

class _FollowMarketPageState extends State<FollowMarketPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  final FollowMarketModel model = FollowMarketModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      color: AppColors.appBackground,
      child: Column(children: <Widget>[
        SizedBox(
          height: 60,
          child: Row(
            children: [
              Expanded(
                child: SearchWidget(
                  controller: _searchController,
                  hintText: S.of(context).hintTextInputItemName,
                  onEditingClick: (value) {
                    NavigatorUtils.push<String>(context,
                            SearchIndexPageRoute(getKeyWorkResult: true))
                        .then(_onKeywordChanged);
                  },
                  onValueChangedCallBack: (value) {
                    _onKeywordChanged(value);
                  },
                ),
              ),
              // 屏蔽功能
              // IconButton(
              //     onPressed: _clearInvalidMarket,
              //     icon: IconFont(
              //       IconNames.icon_qingchuhuancun,
              //       size: 15,
              //     ))
            ],
          ),
        ),
        Expanded(
          child: ProviderWidget<FollowMarketModel>(
            builder: buildFollowMarket,
            model: model,
            onModelReady: (model) => model.refresh(),
            autoDispose: true,
            child: buildFollowMarket(context, model, null),
          ),
        ),
      ]),
    );
  }

  /*
  创建内容列表
   */
  Widget buildFollowMarket(
      BuildContext context, FollowMarketModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
          itemCount: model.list.length,
          separatorBuilder: (context, index) {
            final item = model.list[index];
            final market = item.market;
            return Divider(
              height: market == null ? 0 : 1,
            );
          },
          itemBuilder: (context, index) {
            final item = model.list[index];
            return buildMarket(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      forbidPullUp: true,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyCollect,
      emptyShowStr: S.of(context).noCollectItem,
    );
  }

  /*
  创建单个关注单品item
   */
  Widget buildMarket(BuildContext context, FollowMarket item) {
    final market = item.market;
    if (market == null) {
      Flog('无效关注单品');
      return Container();
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        NavigatorUtils.push(
          context,
          SecondaryDetailsRoute(goodsId: market.id),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // 物品图
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      child: SizedBox(
                        height: 59,
                        width: 88,
                        child: Stack(
                          children: [
                            AccessorySimpleCover(
                              url: market.showIconUrl,
                              rarityColor: showRarityStrColor(market.rarity),
                            ),
                            if (market.isCanBug == false)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 6),
                                decoration: const BoxDecoration(
                                  color: Color(0xB3000000),
                                  borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(6)),
                                ),
                                child: Text(
                                  S.current.hadInvalid,
                                  style: const TextStyle(
                                    color: AppColors.colorFFF,
                                    fontSize: 7,
                                  ),
                                ),
                              )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Opacity(
                        opacity: market.isCanBug ? 1.0 : 0.5,
                        child: Container(
                          margin: const EdgeInsets.only(left: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                market.name.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.fromHex("#14191E"),
                                ),
                              ),
                              Gaps.vGap10,
                              Text(
                                '￥' + market.price.toString(),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.fromHex("#FFBB34"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          market.isCanBug
                              ? BtnCustomWidget(
                                  minWidth: 85,
                                  minHeight: 35,
                                  radius: 6,
                                  title: S.of(context).commonBtnTitleBuy,
                                  titleSize: 14,
                                  onPressed: () {
                                    final marketId = item.market?.id;
                                    if (marketId != null) {
                                      NavigatorUtils.push(
                                        context,
                                        SecondaryDetailsRoute(
                                            goodsId: marketId),
                                      );
                                    }
                                  },
                                )
                              : BtnCustomWidget(
                                  title: S.of(context).commonBtnTitleToMarket,
                                  minWidth: 85,
                                  minHeight: 35,
                                  radius: 6,
                                  titleColor: AppColors.primaryYellow,
                                  titleSize: 14,
                                  backgroundColor: Colors.transparent,
                                  borderColor: AppColors.primaryYellow,
                                  onPressed: () {
                                    final marketHashName =
                                        item.market?.marketHashName;
                                    if (marketHashName != null) {
                                      NavigatorUtils.push(
                                        context,
                                        LevelDetailsRoute(
                                          marketHashName: marketHashName,
                                        ),
                                      );
                                    }
                                  },
                                )
                        ],
                      ),
                    )
                  ],
                ),
                Opacity(
                  opacity: market.isCanBug ? 1.0 : 0.5,
                  child: AccessoryAbrasionSticker(
                    exteriorValue: item.market?.exteriorValue,
                    stickerJson: item.market?.stickerJson.toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 搜索关键词变化
  void _onKeywordChanged(String? value) {
    if (value == null) {
      return;
    }
    _searchController.text = value;
    model.keyword = _searchController.text;
    model.refresh();
  }

  @override
  bool get wantKeepAlive => true;
}
