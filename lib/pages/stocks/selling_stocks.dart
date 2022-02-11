import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/log_utils.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rxdart/rxdart.dart';

import 'model/inventory_data.dart';
import 'model/selling_inventory.dart';

class SellingStockPageModel
    extends ViewStateRefreshListModel<SellingInventory> {
  /// 搜索关键字
  String? keyword;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  @override
  Future<List<SellingInventory>> loadData({int pageNum = 1}) async {
    List<SellingInventory> ret = [];
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> response = await api.myMarket(
        page: pageNum,
        size: ViewStateRefreshListModel.pageSize,
        keyword: keyword,
        orderBy: sort);
    if (response.isSuccess && response.data!.code == 0) {
      ret.addAll(response.data!.items.map((p0) => SellingInventory(p0)));
    }
    return ret;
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

  /// 选中条目的口袋
  final Pocket<SellingInventory> _pocket = Pocket();

  bool get allItemPicked =>
      _model.list.length == _pocket.count && _pocket.isNotEmpty;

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
          /// 搜索入口
          SearchWidget(
            controller: _searchController,
            onEditingClick: (value) {
              NavigatorUtils.push<String>(
                      context, SearchIndexPageRoute(getKeyWorkResult: true))
                  .then((value) {
                if (value == null) {
                  return;
                }
                _searchController.text = value;
                _pocket.removeAll();
                _model.keyword = _searchController.text;
                _model.refresh();
              });
            },
          ),
          FutureBuilder<InventoryData>(
            builder: _buildStocksSummary,
          ),
          Expanded(
            child: ProviderWidget<SellingStockPageModel>(
                builder: _buildBody,
                model: _model,
                onModelReady: (model) {
                  model.initData();
                }),
          ),
        ],
      ),
    );
  }

  Widget _buildStocksSummary(BuildContext context, AsyncSnapshot snapshot) {
    InventoryData? data = snapshot.data;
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
                  text: (data?.total ?? 0).toString(),
                  style: buildHighlightTextStyle(),
                ),
                TextSpan(text: ' 件'),
                TextSpan(text: '估值 '),
                TextSpan(
                  text: (data?.value ?? 0).toString(),
                  style: buildHighlightTextStyle(),
                ),
              ],
            ),
          ),
          Expanded(child: Container()),
          DropdownButtonHideUnderline(
            child: ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton<int>(
                isDense: true,
                alignment: AlignmentDirectional.center,
                style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                value: _model.sort,
                items: [
                  DropdownMenuItem(
                    value: 0,
                    child: Text('默认排序'),
                  ),
                  DropdownMenuItem(
                    value: 1,
                    child: Text('最新上架'),
                  ),
                  DropdownMenuItem(
                    value: 2,
                    child: Text('价格升序'),
                  ),
                  DropdownMenuItem(
                    value: 3,
                    child: Text('价格降序'),
                  ),
                  DropdownMenuItem(
                    value: 4,
                    child: Text('磨损升序'),
                  ),
                  DropdownMenuItem(
                    value: 5,
                    child: Text('磨损降序'),
                  ),
                ],
                onChanged: (value) {
                  _model.sort = value ?? 0;
                  _model.refreshController.requestRefresh();
                },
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

  Widget _buildBody(
      BuildContext context, SellingStockPageModel model, Widget? child) {
    Log.info(
        'model state, busy: ${model.isBusy}, error: ${model.isError}, empty: ${model.isEmpty}, ');
    Widget? mainWidget = null;
    if (model.list.isNotEmpty) {
      mainWidget = AlignedGridView.count(
        crossAxisCount: 2,
        itemCount: model.list.length,
        padding: EdgeInsets.only(
          left: Dimens.gap_dp15,
          right: Dimens.gap_dp15,
        ),
        crossAxisSpacing: Dimens.gap_dp8,
        mainAxisSpacing: Dimens.gap_dp8,
        itemBuilder: buildItemWidget,
      );
    } else if (model.isBusy) {
      mainWidget = Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryYellow,
        ),
      );
    } else if (model.isError) {
      mainWidget = Center(
        child: Text('出错啦！请稍后再试...'),
      );
    } else if (model.isEmpty) {
      mainWidget = Center(
        child: Text('暂无数据...'),
      );
    } else {
      mainWidget = Center(
        child: Text('未知状态！请向应用开发者反馈，谢谢！'),
      );
    }
    return Column(
      children: [
        Expanded(
          child: SmartRefresher(
            controller: model.refreshController,
            header: WaterDropHeader(),
            footer: RefresherFooter(),
            onRefresh: () {
              model.refresh();
              _pocket.removeAll();
            },
            onLoading: model.loadMore,
            enablePullUp: true,
            child: mainWidget,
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
    );
  }

  Widget? buildItemWidget(BuildContext context, int index) {
    if (index >= _model.list.length || index < 0) {
      return null;
    }
    SellingInventory item = _model.list[index];
    return SteamStockSelectable(
      data: item,
      enableSellingMarker: false,
      initValue: _pocket.include(item),
      onValueChange: (value) {
        setState(() {
          if (value) {
            _pocket.add(item);
          } else {
            _pocket.remove(item);
          }
        });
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
            groupValue: allItemPicked,
            onChanged: (bool? value) {
              print('Radio');
            },
          ),
          TextButton(
            onPressed: () {
              setState(() {
                final pickAll = !allItemPicked;
                _pocket.removeAll();
                if (pickAll) {
                  _pocket.addAll(_model.list);
                }
              });
            },
            style: ButtonStyle(
              minimumSize: MaterialStateProperty.all(Size(1, 1)),
              padding: MaterialStateProperty.all(EdgeInsets.zero),
            ),
            child: Text(
              (allItemPicked ? '全不选' : '全选') +
                  '（${_pocket.count}/${_model.list.length}）',
              style: TextStyle(
                color: AppColors.primaryBtnText,
                fontSize: 13,
              ),
            ),
          ),
          // ConvenientButton(direction: Axis.horizontal, children: [
          //   Text(
          //     '重置',
          //     style: TextStyle(
          //       color: AppColors.primaryBtnText,
          //       fontWeight: FontWeight.w500,
          //       fontSize: 13,
          //     ),
          //   ),
          //   SizedBox(
          //     width: 5,
          //   ),
          //   IconFont(
          //     IconNames.icon_reset,
          //     size: 14,
          //   ),
          // ]),
          Spacer(),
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
    if (_pocket.isEmpty) {
      toastInfo('请选择需要改价的饰品');
      return;
    }
    final route = ModifyPricePageRoute(
      items: _pocket.items,
      onSuccess: () {
        _pocket.removeAll();
        _model.refresh();
      },
    );
    context.router.push(route);
  }

  /// 下架
  _confirmUnsell(BuildContext context) {
    if (_pocket.isEmpty) {
      toastInfo('请选择需要下架的饰品');
      return;
    }
    AppDialog(
      barrierDismissible: false,
      title: '下架确认',
      content: '确认下架选中的饰品吗？（共{ ' + _pocket.count.toString() + ' }件）',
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

              /// 准备下架数据
              final data = _pocket.items.map((e) => e.id);
              Response<PackInt> response =
                  await getOpenapi().getMarketApi().itemsOffline(
                        marketsOffIn:
                            MarketsOffIn((m) => m.data = ListBuilder(data)),
                      );

              _dialogActionsEnabled.add(true);
              _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? '未知网络错误');
                return;
              }

              /// 请求成功，业务失败
              else if (response.data!.code != 0) {
                toastInfo(response.data!.msg!);
                return;
              }

              toastInfo('下架成功');
              context.router.pop();
              _pocket.removeAll();
              _model.refresh();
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
