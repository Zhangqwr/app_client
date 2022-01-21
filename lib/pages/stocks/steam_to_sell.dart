import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/stocks/model/SteamInventory+Extension.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/search.dart';
import 'package:cs2go_app/widgets/skeleton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SteamToSellPageModel extends ViewStateRefreshListModel<SteamInventory> {
  @override
  Future<List<SteamInventory>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> response =
        await api.getSteamInventory(page: pageNum);
    if (response.statusCode == 200 && response.data!.code == 0) {
      return response.data!.items.asList();
    }
    return [];
  }
}

class SteamToSellPage extends StatefulWidget {
  final SteamToSellPageModel model = SteamToSellPageModel();
  final bool enableNavigationBar;
  SteamToSellPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  _SteamToSellPageState createState() => _SteamToSellPageState();
}

class _SteamToSellPageState extends State<SteamToSellPage> {
  // 是否选中全部
  bool _isPickAll = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.enableNavigationBar ? buildAppbar(context) : null,
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: [
          // 搜索和顶部距离
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          // 搜索框
          SearchPage(),
          buildStocksSummary(context),
          // 主体列表
          Expanded(
            child: ProviderWidget<SteamToSellPageModel>(
              builder: buildRefreshList,
              model: widget.model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildRefreshList(context, widget.model, null),
            ),
          ),
          Divider(
            height: 1,
          ),
          // 选中概览
          buildPickSummary(context),
          // 安全区填充
          buildBottomSafeAreaPadding(context),
        ],
      ),
    );
  }

  AppBar buildAppbar(BuildContext context) {
    return AppBar(
      title: Text('从steam上架'),
    );
  }

  Widget buildStocksSummary(BuildContext context) {
    TextStyle highlightStyle =
        TextStyle(fontSize: 13, color: Color(0xFFFFBB34));
    return Container(
      height: 44,
      padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 13, color: Color(0xFF666666)),
              children: [
                TextSpan(text: '件数 '),
                TextSpan(
                  text: '10',
                  style: highlightStyle,
                ),
                TextSpan(text: ' 件'),
                TextSpan(text: '估值 '),
                TextSpan(
                  text: '¥ 23.23',
                  style: highlightStyle,
                ),
              ],
            ),
          ),
          Expanded(child: Container()),
          DropdownButtonHideUnderline(
            child: ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                isDense: true,
                alignment: AlignmentDirectional.center,
                style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                value: '价格排序',
                items: [
                  DropdownMenuItem(
                    value: '价格排序',
                    child: Text('价格排序'),
                  ),
                  DropdownMenuItem(
                    value: '加入时间',
                    child: Text('加入时间'),
                  ),
                ],
                onChanged: (value) {},
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: IconFont(
              IconNames.icon_screen,
              size: 14,
            ),
            constraints: BoxConstraints(maxWidth: 30, maxHeight: 20),
            padding: EdgeInsets.only(
                left: Dimens.gap_dp15, right: 0, top: 0, bottom: 0),
          ),
        ],
      ),
    );
  }

  Widget buildRefreshList(
      BuildContext context, SteamToSellPageModel model, Widget? child) {
    if (model.isBusy) {
      return SkeletonList(
        length: model.list.length,
        builder: (context, index) => CoinRankingListItemSkeleton(),
      );
    }
    if (model.isEmpty) {
      return Text('暂无数据');
    }
    // return Text("我是列表,长度：" + model.list.length.toString() );
    return SmartRefresher(
      controller: model.refreshController,
      header: WaterDropHeader(),
      footer: RefresherFooter(),
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      enablePullUp: true,
      child: MasonryGridView.builder(
        gridDelegate:
            SliverSimpleGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: widget.model.list.length,
        itemBuilder: buildItemWidget,
      ),
    );
  }

  Widget buildItemWidget(BuildContext context, int index) {
    SteamInventory item = widget.model.list[index];
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16.0 / 9.0,
          child: Container(
            child: NetImage(
              fit: BoxFit.cover,
              url: item.cover,
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.green,
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '磨损：',
                    )
                  ],
                ),
                Text(
                  item.name,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Color(0xFF14191E), fontSize: 12.0),
                ),
                Text(item.amount.toString())
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget buildPickSummary(BuildContext context) {
    return Container(
      color: AppColors.barBackground,
      height: 44.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Radio(
            activeColor: AppColors.primaryBtnText,
            value: true,
            groupValue: _isPickAll,
            onChanged: (bool? value) {},
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _isPickAll = !_isPickAll;
              });
            },
            style: ButtonStyle(
              minimumSize: MaterialStateProperty.all(Size(1, 1)),
              padding: MaterialStateProperty.all(EdgeInsets.zero),
            ),
            child: Text(
              '全选（1/30）',
              style: TextStyle(color: AppColors.primaryBtnText),
            ),
          ),
          ConvenientButton(direction: Axis.horizontal, children: [
            Text(
              '重置',
              style: TextStyle(
                  color: AppColors.primaryBtnText, fontWeight: FontWeight.w500),
            ),
            SizedBox(
              width: 5,
            ),
            IconFont(
              IconNames.icon_reset,
              size: 14,
            ),
          ]),
          Expanded(child: Container()),
          ElevatedButton(
            onPressed: () {},
            child: Text('上架'),
            style: ButtonStyle(
              foregroundColor:
                  MaterialStateProperty.all(AppColors.primaryBtnText),
              backgroundColor: MaterialStateProperty.all(Color(0xFFFFBB34)),
              padding: MaterialStateProperty.all(
                  EdgeInsets.symmetric(horizontal: 25, vertical: 5)),
            ),
          ),
          SizedBox(
            width: 16,
          )
        ],
      ),
    );
  }

  Widget buildBottomSafeAreaPadding(BuildContext context) {
    final query = MediaQuery.of(context);
    return Container(
      height: query.padding.bottom,
      color: AppColors.barBackground,
    );
  }
}
