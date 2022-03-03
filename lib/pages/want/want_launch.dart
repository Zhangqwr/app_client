import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
// import 'package:cs2go_app/widgets/search.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WantLaunchModel extends ViewStateRefreshListModel<Wanted> {
  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getWantedApi();
    Response<PageWanted> resp =
        await api.wantedMine(status: 1, page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class WantLaunchPage extends StatefulWidget {
  WantLaunchPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantLaunchPageState createState() => _WantLaunchPageState();
}

class _WantLaunchPageState extends State<WantLaunchPage>
    with SingleTickerProviderStateMixin {
  /// 搜索控制器
  TextEditingController _searchController = TextEditingController();

  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  late OrderSummary statistics;

  WantLaunchModel model = WantLaunchModel();

  @override
  void initState() {
    super.initState();
    _calculation = _initPageData();
  }

  Future<void> _initPageData() async {
    // 物品详情
    final api = getOpenapi().getOrderApi();
    try {
      final Response<PackListAppModelsSchemasMarketOrderSummary> res =
          await api.buyOrderSummary();
      if (res.statusCode == 200 && res.data!.code == 0) {
        print(res);
        print(res.data);
        print(res.data!.data!);
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // SearchPage(
        //   callBack: (data) {
        //     print(data);
        //   },
        // ),
        /// 搜索入口
        SearchWidget(
          controller: _searchController,
          onEditingClick: (value) {
            NavigatorUtils.push<String>(
                    context, SearchIndexPageRoute(getKeyWorkResult: true))
                .then(_onKeywordChanged);
          },
          onValueChangedCallBack: (value) {
            _onKeywordChanged(value);
          },
        ),
        Container(
          height: 30,
          width: double.infinity,
          alignment: Alignment.center,
          color: Colours.ADColor('#14191E'),
          child: Text.rich(
            TextSpan(
              style: TextStyle(
                color: Colours.ADColor('#FFFFFF'),
                fontSize: 12,
              ),
              children: [
                TextSpan(
                  text: "当前求购",
                ),
                TextSpan(
                  text: " 11 ",
                  style: TextStyle(color: Colours.ADColor('#FFBB34')),
                ),
                TextSpan(
                  text: "件饰品，冻结余额",
                ),
                TextSpan(
                  text: " ¥ 233.22 ",
                  style: TextStyle(color: Colours.ADColor('#FFBB34')),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantLaunchModel>(
              builder: buildBody,
              model: model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, WantLaunchModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: model.list.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Wanted item = model.list[index];

            return InkWell(
              onTap: () {
                NavigatorUtils.push(
                  context,
                  WantDetailRoute(
                    item: item,
                  ),
                );
              },
              child: buildNode(context, item),
            );
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }

  /// 搜索关键词变化
  _onKeywordChanged(String? keyword) {
    if (keyword == null) {
      return;
    }
    print(keyword);
    _searchController.text = keyword;
  }
}

Widget buildNode(BuildContext context, Wanted item) {
  return Padding(
    padding: const EdgeInsets.all(13.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            '${item.createTime.formattedByYYYYMMDDHHMMSS}',
            style: TextStyle(
              color: Colours.ADColor('#282828'),
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
        Row(
          children: [
            Container(
              decoration: new BoxDecoration(
                borderRadius: new BorderRadius.all(Radius.circular(6)),
                image: new DecorationImage(
                  image: new ExactAssetImage(Assets.images.itemBg.path),
                  fit: BoxFit.fill,
                ),
              ),
              height: 59,
              width: 88,
              alignment: Alignment.center,
              child: NetImage(
                height: 50,
                url: SteamUtils.buildImage(
                  withToken: item.itemIcon.toString(),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 7.0),
                child: Container(
                  height: 55,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 180,
                        child: Text(
                          '${item.itemName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.0,
                            color: Colours.titleFontWeightBold,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: RichText(
                          text: TextSpan(
                            text: '¥ ${item.amount}',
                            style: TextStyle(
                              color: Colours.inputIconColor,
                              fontSize: 13.0,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: '（当前最高：需要修改）',
                                style: TextStyle(
                                  color: Colours.color_graytext,
                                  fontSize: 13.0,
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
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '正在求购',
                    style: TextStyle(
                      color: Colours.ADColor('#666666'),
                      fontSize: 13.0,
                    ),
                  ),
                ),
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 13.0,
                      color: Colours.ADColor('#666666'),
                    ),
                    children: [
                      TextSpan(
                        text: "${item.finishNum}",
                        style: TextStyle(
                          color: Colours.ADColor('#FFBB34'),
                        ),
                      ),
                      TextSpan(text: "/${item.totalNum}"),
                    ],
                  ),
                ),
              ],
            )
          ],
        )
      ],
    ),
  );
}
