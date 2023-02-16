import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/game_select_state_mixin.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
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
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
关注品类列表详情的Model
 */
class FollowClassModel extends ViewStateRefreshListModel<FollowClass> {
  /// 搜索关键字
  String? keyword;

  @override
  Future<List<FollowClass>> loadData({int pageNum = 1}) async {
    /// TODO: 接口添加gameId支持
    final api = BaseNetWork.instance.openapi.getMeApi();
    final resp = await api.followClassList(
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

/// 收藏品类列表页
class FollowClassPage extends StatefulWidget {
  const FollowClassPage({Key? key}) : super(key: key);

  @override
  _FollowClassPageState createState() => _FollowClassPageState();
}

class _FollowClassPageState extends State<FollowClassPage>
    with AutomaticKeepAliveClientMixin, GameSelectStateMixin {
  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  final FollowClassModel model = FollowClassModel();

  @override
  void initState() {
    super.initState();
    EventTrackerCollect.enterSpuCollectPage();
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
      child: Column(
        children: <Widget>[
          Container(
            color: AppColors.colorFFF,
            height: 40,
            child: Row(
              children: [
                Expanded(
                  child: SearchWidget(
                    controller: _searchController,
                    hintText: S.of(context).hintTextInputClassName,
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
              ],
            ),
          ),
          Expanded(
            child: ProviderWidget<FollowClassModel>(
              builder: buildFollowClass,
              model: model,
              onModelReady: (model) => model.refresh(),
              autoDispose: true,
              child: buildFollowClass(context, model, null),
            ),
          ),
        ],
      ),
    );
  }

  /*
  创建内容列表
   */
  Widget buildFollowClass(
      BuildContext context, FollowClassModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: EdgeInsets.only(top: 6, bottom: duPaddingBottom(context)),
          itemCount: model.list.length,
          separatorBuilder: (context, index) {
            final item = model.list[index];
            final steamItem = item.item;
            final double height = steamItem == null ? 0 : 6;
            return Divider(
              color: Colors.transparent,
              height: height,
              thickness: height,
            );
          },
          itemBuilder: (context, index) {
            final item = model.list[index];
            return buildFollowNode(context, item);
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
      emptyShowStr: S.of(context).noCollectClass,
    );
  }

  /*
  创建单个收藏品类item
   */
  Widget buildFollowNode(BuildContext context, FollowClass item) {
    final steamItem = item.item;
    final double iconWidth = AccessoryImageDimens.w152.customFit;
    if (steamItem == null) {
      Log.d('无效关注品类');
      return Container();
    }
    return GestureDetector(
      onTap: () {
        EventTrackerCollect.clickSpuCollectCard();
        NavigatorUtils.push(
          context,
          AccessoryCategoryDetailPageRoute(
            marketHashName: steamItem.marketHashName.toString(),
          ),
        );
      },
      child: Container(
        color: AppColors.colorFFF,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 物品图
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(4)),
                        child: SizedBox(
                          width: iconWidth,
                          child: AccessorySimpleCover(
                            url: steamItem.showIconUrl,
                            appId: steamItem.appId,
                            aspectRatio: AccessoryImageDimens.ratio_w152,
                            rarityColor:
                                showRarityStrColor(steamItem.rarityColor),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          width: iconWidth,
                          margin: const EdgeInsets.only(left: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 名称
                              Text(
                                steamItem.localMarket.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.color333,
                                    fontWeight: fontWeightMedium),
                              ),
                              Gaps.vGap10,
                              // 价格
                              RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                      fontSize: 10, color: AppColors.color666),
                                  children: [
                                    TextSpan(
                                        text: S.of(context).commonBtnTitleSell),
                                    TextSpan(
                                      text: steamItem.showPublicPrice
                                          .insertSymbolAtStart(
                                              currency:
                                                  steamItem.publicCurrency),
                                      style: const TextStyle(
                                          color: AppColors.primaryYellow,
                                          fontSize: 13),
                                    ),
                                    TextSpan(
                                        text:
                                            '  ${S.of(context).commonBtnTitleWant}'),
                                    TextSpan(
                                      text: steamItem.showMaxWantedPrice
                                          .insertSymbolAtStart(
                                              currency:
                                                  steamItem.currencyLocal),
                                      style: const TextStyle(
                                          color: AppColors.primaryYellow,
                                          fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Column(
                          children: [
                            Text(
                              '${steamItem.sellVolume ?? 0}${S.of(context).currentSellingNum}',
                              style: const TextStyle(
                                  color: AppColors.color666, fontSize: 10),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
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
