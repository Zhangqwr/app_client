import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
关注单品列表详情的Model
 */
class FollowMarketModel extends ViewStateRefreshListModel<FollowMarket> {
  /// 搜索关键字
  String? keyword;

  @override
  Future<List<FollowMarket>> loadData({int pageNum = 1}) async {
    /// TODO: 接口添加gameId支持
    final api = BaseNetWork.instance.openapi.getMeApi();
    final resp = await api.followMarketList(
        appId: defaultGameSelectStore.currentGame.id,
        page: pageNum,
        size: pageSize,
        keyword: keyword);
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
    with
        SingleTickerProviderStateMixin,
        AutomaticKeepAliveClientMixin,
        GameSelectStateMixin {
  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  final FollowMarketModel model = FollowMarketModel();

  @override
  void initState() {
    super.initState();
    EventTrackerCollect.enterSkuCollectPage();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  reloadDataByGameSelected() {
    _searchController.text = "";
    model.keyword = "";
    model.refreshController.requestRefresh();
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
    final double iconWidth = AccessoryImageDimens.w152.customFit;
    if (market == null) {
      Log.d('无效关注单品');
      return Container();
    }
    return CustomGestureDetector(
      onTap: () {
        turnToSecondaryDetails(
            context: context,
            appAsset: market.appAsset,
            hashName: market.marketHashName,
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
                        width: iconWidth,
                        child: Stack(
                          children: [
                            AccessorySimpleCover(
                              aspectRatio: AccessoryImageDimens.ratio_w152,
                              url: market.showIconUrl,
                              appId: market.appId,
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
                          width: iconWidth,
                          margin: const EdgeInsets.only(left: 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 名称
                              Text(
                                market.localMarket.toString(),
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
                                market.sellPrice.toString().insertSymbolAtStart(
                                    currency: market.currencyLocal),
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
                // 磨损度、印花、款式
                Opacity(
                  opacity: market.isCanBug ? 1.0 : 0.5,
                  child: AccessoryAbrasionSticker(
                    exteriorValue: item.market?.exteriorValue,
                    stickerJson: item.market?.stickerJson.toList(),
                    phaseValue: item.market?.phaseName,
                    phaseColor: item.market?.phaseColor,
                  ),
                ),
                Gaps.vGap10,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Spacer(),
                    // 购买、前往市场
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
                                EventTrackerCollect.clickSkuCollectBuyBtn();
                                turnToSecondaryDetails(
                                    context: context,
                                    appAsset: appAsset,
                                    hashName: item.market?.marketHashName,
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
                                EventTrackerCollect
                                    .clickSkuCollectEnterMallBtn();
                                NavigatorUtils.push(
                                  context,
                                  AccessoryCategoryDetailPageRoute(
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
