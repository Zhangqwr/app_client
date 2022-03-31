import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/want/want_recv_model.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';

class WantRecvData extends ViewStateRefreshListModel<WantRecvModel> {
  /// 搜索关键字
  // ignore: override_on_non_overriding_member
  String? keyword;

  @override
  Future<List<WantRecvModel>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getSteamInventoryApi();
    Response<PageSteamItem> response =
        await api.steamAllItem(keyword: keyword, page: pageNum);
    if (response.isSuccess && response.data!.code == 0) {
      return response.data!.items
          .map((p0) => WantRecvModel(p0))
          .toList(growable: false);
    }
    return [];
  }
}

/// 发起求购页面
class WantRecvPage extends StatefulWidget {
  const WantRecvPage({Key? key}) : super(key: key);

  @override
  _WantRecvPageState createState() => _WantRecvPageState();
}

class _WantRecvPageState extends State<WantRecvPage>
    with SingleTickerProviderStateMixin {
  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  WantRecvData model = WantRecvData();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 搜索入口
        Container(
          color: AppColors.colorFFF,
          child: Row(
            children: [
              Expanded(
                  child: SearchWidget(
                controller: _searchController,
                onEditingClick: (value) {
                  NavigatorUtils.push<String>(
                          context, SearchIndexPageRoute(getKeyWorkResult: true))
                      .then((value) {
                    if (value == null) {
                      return;
                    }
                    _searchController.text = value;
                    model.keyword = _searchController.text;
                    model.refresh();
                  });
                },
              )),
              IconButton(
                onPressed: () {},
                icon: IconFont(
                  IconNames.icon_screen,
                  size: 12,
                  color: "#8C9196",
                ),
              )
            ],
          ),
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<WantRecvData>(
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

  Widget buildBody(BuildContext context, WantRecvData model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return Container(
          margin: const EdgeInsets.all(Dimens.screenPadding),
          child: AlignedGridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: model.list.length,
            // 一行的个数
            crossAxisCount: 2,
            // 物品之间的距离
            crossAxisSpacing: 10,
            // 物品底部的距离
            mainAxisSpacing: 10,
            itemBuilder: (context, index) {
              WantRecvModel item = model.list[index];
              return buildNode(context, item);
            },
          ),
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }
}

Widget buildNode(BuildContext context, WantRecvModel item) {
  return GestureDetector(
    child: Stack(
      children: [
        SteamStock(
          data: item,
          enableStatusTag: false,
        ),
      ],
    ),
    onTap: () async {
      /// 条件检查
      final checker = RequirementChecker.only(items: [
        RequirementItem.account,
        RequirementItem.steamTradeLink,
      ]);
      final processor = await checker.check();
      if (processor != null) {
        processor.process(context);
        return;
      }
      NavigatorUtils.push(
        context,
        WantCreationPageRoute(marketHashName: item.base.marketHashName),
      );
    },
  );
}
