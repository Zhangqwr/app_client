import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/pages/level_details/secondary_details.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';

/*
关注单品的Model（需要在本地全局保持最新数据）
 */
class FollowMarketIdsModel extends ViewStateRefreshListModel<String> {
  @override
  Future<List<String>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMeApi();
    Response<PackListStr> resp = await api.followMarketIdList();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!.asList();
    }
    return [];
  }

  /*
  单品是否收藏
   */
  bool isFollowed({String? appAsset}) {
    if (appAsset == null || appAsset.isEmpty) {
      return false;
    }
    bool hadFollow = list.contains(appAsset);
    return hadFollow;
  }

  /*
  更新单个物品的收藏状态
   */
  void uploadMarketCollectState(String? appAsset, bool flag) {
    if (appAsset == null || appAsset.isEmpty) {
      return;
    }
    var lastedSet = list.toSet();
    if (flag) {
      lastedSet.add(appAsset);
    } else {
      lastedSet.remove(appAsset);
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
    final api = BaseNetWork.instance.openapi.getMeApi();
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
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      color: AppColors.appBackground,
      child: Column(children: <Widget>[
        Container(
          color: AppColors.colorFFF,
          height: 40,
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
          padding: EdgeInsets.only(top: 6, bottom: duPaddingBottom(context)),
          itemCount: model.list.length,
          separatorBuilder: (context, index) {
            final item = model.list[index];
            final market = item.market;
            final double height = market == null ? 0 : 6;
            return Divider(
              color: Colors.transparent,
              height: height,
              thickness: height,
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
    final double iconHeight = AccessoryImageDimens.h98.h;
    if (market == null) {
      Log.d('无效关注单品');
      return Container();
    }
    return CustomGestureDetector(
      onTap: () {
        turnToSecondaryDetails(
            context: context,
            appAsset: market.appAsset,
            steamAppAsset: null);
      },
      child: Container(
        color: AppColors.colorFFF,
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
                        height: iconHeight,
                        child: Stack(
                          children: [
                            AccessorySimpleCover(
                              aspectRatio: AccessoryImageDimens.ratio152_98,
                              url: market.showIconUrl,
                              rarityColor:
                                  showRarityStrColor(market.rarityColor),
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
                          height: iconHeight,
                          margin: const EdgeInsets.only(left: 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 名称
                              Text(
                                market.marketName.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.color333,
                                ),
                              ),
                              Gaps.vGap10,
                              // 价格
                              Text(
                                market.price.toString().insertSymbolAtStart(),
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.primaryYellow,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Opacity(
                  opacity: market.isCanBug ? 1.0 : 0.5,
                  child: AccessoryAbrasionSticker(
                    exteriorValue: item.market?.exteriorValue,
                    stickerJson: item.market?.stickerJson.toList(),
                  ),
                ),
                Gaps.vGap10,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Spacer(),
                    market.isCanBug
                        ? BtnCustomWidget(
                            minWidth: 85,
                            height: 26,
                            title: S.of(context).commonBtnTitleBuy,
                            titleSize: 11,
                            titleColor: AppColors.colorFFF,
                            onPressed: () {
                              final appAsset = item.market?.appAsset;
                              if (appAsset != null) {
                                turnToSecondaryDetails(
                                    context: context,
                                    appAsset: appAsset,
                                    steamAppAsset: null);
                              }
                            },
                          )
                        : BtnCustomWidget(
                            title: S.of(context).commonBtnTitleToMarket,
                            minWidth: 85,
                            height: 26,
                            titleColor: AppColors.primaryYellow,
                            titleSize: 11,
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
                )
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
