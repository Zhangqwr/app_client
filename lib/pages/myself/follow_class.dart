import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
关注品类的Model（需要在本地全局保持最新数据）
 */
class FollowClassIdsModel extends ViewStateRefreshListModel<String> {
  @override
  Future<List<String>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PackListStr> resp = await api.followClassIdList();
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.data!.asList();
    }
    return [];
  }

  /*
  品类是否收藏
   */
  bool isFollowed({String? marketHashName}) {
    if (marketHashName == null || marketHashName.isEmpty) {
      return false;
    }
    bool hadFollow = list.contains(marketHashName);
    return hadFollow;
  }

  /*
  更新单个分类的收藏状态
   */
  void uploadClassCollectState(String? marketHashName, bool flag) {
    if (marketHashName == null || marketHashName == '0') {
      return;
    }
    var lastedSet = list.toSet();
    if (flag) {
      lastedSet.add(marketHashName);
    } else {
      lastedSet.remove(marketHashName);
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
关注品类列表详情的Model
 */
class FollowClassModel extends ViewStateRefreshListModel<FollowClass> {
  /// 搜索关键字
  String? keyword;

  @override
  Future<List<FollowClass>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMeApi();
    Response<PageFollowClass> resp = await api.followClassList(
        page: pageNum, size: pageSize, keyword: keyword);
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
    with AutomaticKeepAliveClientMixin {
  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  final FollowClassModel model = FollowClassModel();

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
      child: Column(
        children: <Widget>[
          SizedBox(
            height: 60,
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
          itemCount: model.list.length,
          separatorBuilder: (context, index) {
            final item = model.list[index];
            final steamItem = item.item;
            return Divider(
              height: steamItem == null ? 0 : 1,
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
    if (steamItem == null) {
      Log.d('无效关注品类');
      return Container();
    }
    return GestureDetector(
      onTap: () {
        NavigatorUtils.push(
          context,
          LevelDetailsRoute(
            marketHashName: steamItem.marketHashName.toString(),
          ),
        );
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      // 物品图
                      Container(
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(6)),
                          image: DecorationImage(
                            image: ExactAssetImage(Assets.images.itemBg.path),
                            fit: BoxFit.fill,
                          ),
                        ),
                        height: 72,
                        width: 110,
                        alignment: Alignment.center,
                        child: NetImage(
                          height: 87,
                          url: steamItem.showIconUrl,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          margin: const EdgeInsets.only(left: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                steamItem.name.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.fromHex("#14191E"),
                                    fontWeight: fontWeightMedium),
                              ),
                              Gaps.vGap10,
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.fromHex('#666666')),
                                  children: [
                                    TextSpan(
                                        text: S.of(context).commonBtnTitleSell),
                                    TextSpan(
                                      text: steamItem.showMinSellPrice
                                          .toMoneyAsSymbol(),
                                      style: const TextStyle(
                                          color: AppColors.primaryYellow,
                                          fontSize: 13),
                                    ),
                                    TextSpan(
                                        text:
                                            '  ${S.of(context).commonBtnTitleWant}'),
                                    TextSpan(
                                      text: steamItem.showMaxWantedPrice
                                          .toMoneyAsSymbol(),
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
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${steamItem.sellVolume ?? 0}${S.of(context).currentSellingNum}',
                              style: TextStyle(
                                  color: AppColors.fromHex('#666666'),
                                  fontSize: 10),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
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
