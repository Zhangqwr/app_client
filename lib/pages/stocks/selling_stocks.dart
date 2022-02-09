import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rxdart/rxdart.dart';

import 'model/SellingInventory.dart';

class SellingStockPageModel
    extends ViewStateRefreshListModel<SellingInventory> {
  @override
  Future<List<SellingInventory>> loadData({int pageNum = 1}) async {
    List<SellingInventory> ret = [];
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> response = await api.myMarket();
    if (response.isSuccess && response.data!.code == 0) {
      ret.addAll(response.data!.items.map((p0) => SellingInventory(p0)));
    }
    return ret;
  }

  List<SellingInventory> _pickedItems = [];

  /// 判断是否可以选中一个item
  bool shouldPick(SellingInventory item) {
    return true;
  }

  /// 选中一个item
  pick(SellingInventory item) {
    _pickedItems.add(item);
  }

  /// 取消选中一个item
  unpick(SellingInventory item) {
    _pickedItems.removeWhere((element) => element.assetid == item.assetid);
  }

  /// 判断一个item是否被选中
  bool isPicked(SellingInventory item) {
    return _pickedItems
            .indexWhere((element) => element.assetid == item.assetid) >=
        0;
  }

  /// 是否有已经选中的条目
  bool get hasPicked {
    return _pickedItems.isNotEmpty;
  }

  /// 获取已经选中的所有条目
  List<SellingInventory> get pickedItems {
    return List<SellingInventory>.from(_pickedItems);
  }
}

class SellingStockPage extends StatefulWidget with AppbarBuilder {
  final bool enableNavigationBar;
  SellingStockPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  _SteamToSellPageState createState() => _SteamToSellPageState();
}

class _SteamToSellPageState extends State<SellingStockPage>
    with StocksBuilder, AutomaticKeepAliveClientMixin {
  /// 数据中心
  final SellingStockPageModel _model = SellingStockPageModel();

  /// 是否选中全部
  bool _isPickAll = false;

  /// 搜索控制器
  TextEditingController _searchController = TextEditingController();

  /// 是否正在请求下架
  BehaviorSubject<bool> _dialogActionsEnabled =
      BehaviorSubject<bool>.seeded(true);

  /// 动态改变确认下架弹窗内容
  final _dialogConfirmContent = BehaviorSubject<Widget>.seeded(
    AppDialogAction.buildConfirmWidget(),
  );

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: widget.enableNavigationBar
          ? widget.buildAppbar(context, '正在售卖')
          : null,
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: [
          // 搜索和顶部距离
          SizedBox(
            height: Dimens.gap_dp15,
          ),
          // 搜索框
          SearchWidget(
            controller: _searchController,
            onEditingClick: (value) {
              NavigatorUtils.push(
                      context, SearchIndexPageRoute(getKeyWorkResult: true))
                  .then((value) {
                _searchController.text = value as String;
              });
            },
          ),
          buildStocksSummary(context),
          // 主体列表
          Expanded(
            child: ProviderWidget<SellingStockPageModel>(
              builder: buildRefreshList,
              model: _model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildRefreshList(context, _model, null),
            ),
          ),
          Divider(
            height: 1,
          ),
          // 选中概览
          SafeAreaBar(
            color: AppColors.barBackground,
            children: [buildPickSummary(context)],
          ),
        ],
      ),
    );
  }

  Widget buildStocksSummary(BuildContext context) {
    return Container(
      height: Dimens.toolbarHeight,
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
                  style: buildHighlightTextStyle(),
                ),
                TextSpan(text: ' 件'),
                TextSpan(text: '估值 '),
                TextSpan(
                  text: '¥ 23.23',
                  style: buildHighlightTextStyle(),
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
      BuildContext context, SellingStockPageModel model, Widget? child) {
    /// 存在需要展示的数据，直接显示
    if (model.list.isNotEmpty) {
      return SmartRefresher(
        controller: model.refreshController,
        header: WaterDropHeader(),
        footer: RefresherFooter(),
        onRefresh: model.refresh,
        onLoading: model.loadMore,
        enablePullUp: true,
        child: AlignedGridView.count(
          crossAxisCount: 2,
          padding: EdgeInsets.all(Dimens.gap_dp15),
          crossAxisSpacing: Dimens.gap_dp8,
          mainAxisSpacing: Dimens.gap_dp8,
          itemBuilder: buildItemWidget,
        ),
      );
    }

    /// 以下情况是没有数据
    if (model.isBusy) {
      return Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryYellow,
        ),
      );
    }
    if (model.isError) {
      return Text('出错啦');
    }
    if (model.isEmpty) {
      return Text('暂无数据');
    }
    return Text("瞬时的初始化状态");
  }

  Widget? buildItemWidget(BuildContext context, int index) {
    if (index >= _model.list.length || index < 0) {
      return null;
    }
    SellingInventory item = _model.list[index];
    return SteamStockSelectable(
      data: item,
      initValue: _model.isPicked(item),
      onValueChange: (value) {
        if (value) {
          _model.pick(item);
        } else {
          _model.unpick(item);
        }
      },
    );
  }

  Widget buildPickSummary(BuildContext context) {
    return Container(
      height: Dimens.toolbarHeight,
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
              style: TextStyle(
                color: AppColors.primaryBtnText,
                fontSize: 13,
              ),
            ),
          ),
          ConvenientButton(direction: Axis.horizontal, children: [
            Text(
              '重置',
              style: TextStyle(
                color: AppColors.primaryBtnText,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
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
          buildCancelButton(
            text: '改价',
            onPressed: () => navigateToModifyPrice(context),
          ),
          SizedBox(
            width: 13,
          ),
          buildConfirmButton(
            text: '下架',
            onPressed: () => _confirmUnsell(context),
          ),
          SizedBox(
            width: 13,
          ),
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

  navigateToModifyPrice(BuildContext context) async {
    if (!_model.hasPicked) {
      toastInfo('请选择需要改价的饰品');
      return;
    }
    final route = ModifyPricePageRoute(
      items: _model.pickedItems,
      onSuccess: () {},
    );
    context.router.push(route);
  }

  /// 下架
  _confirmUnsell(BuildContext context) {
    if (!_model.hasPicked) {
      toastInfo('请选择需要下架的饰品');
      return;
    }
    AppDialog(
      barrierDismissible: false,
      title: '下架确认',
      content:
          '确认下架选中的饰品吗？（共{ ' + _model.pickedItems.length.toString() + ' }件）',
      actions: [
        AppDialogAction.cancel(
          enabled: _dialogActionsEnabled,
          onTap: () {
            Navigator.pop(context);
            _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());
          },
        ),
        AppDialogAction.confirm(
          dynamicContent: _dialogConfirmContent,
          onTap: () async {
            try {
              /// 禁止状态点击无效
              if (_dialogActionsEnabled.value == false) {
                return;
              }
              _dialogActionsEnabled.add(false);
              _dialogConfirmContent.add(AppDialogAction.buildLoadingWidget());
              final api = getOpenapi().getMarketApi();
              Response<PackBool> response =
                  await api.itemOffline(marketOffIn: MarketOffIn((item) {
                item.id = _model.pickedItems.first.base.id;
              }));

              _dialogActionsEnabled.add(true);
              _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());

              if (response.isSuccess && response.data!.data == true) {
                toastInfo('下架成功');
                context.router.pop();
              } else {
                toastInfo(response.data!.msg ?? '未知错误');
              }
            } catch (e) {
              toastInfo(e.toString());
              _dialogActionsEnabled.add(true);
              _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());
            }
          },
        ),
      ],
    ).present(context);
  }

  @override
  bool get wantKeepAlive => true;
}
