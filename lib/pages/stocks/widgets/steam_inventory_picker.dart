import 'package:auto_route/src/router/auto_router_x.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/inventory_data.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/model/steam_inventory_wrapper.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_filter.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SteamInventoryPickerModel
    extends ViewStateRefreshListModel<SteamInventoryWrapper> {
  @override
  int get pageSize => 100;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  /// 搜索关键字
  String? keyword;
  @override
  Future<List<SteamInventoryWrapper>> loadData({int pageNum = 1}) async {
    List<SteamInventoryWrapper> ret = [];
    final api = getOpenapi().getSteamInventoryApi();
    Response<PageSteamInventory> response = await api.getSteamInventory(
      page: pageNum,
      size: pageSize,
      keyword: keyword,
    );
    if (response.isSuccess && response.data!.code == 0) {
      for (final item in response.data!.items) {
        final wrapper = SteamInventoryWrapper(base: item);
        // final Response<PackSteamInventoryExt> resp =
        //     await api.getItemFloat(assetid: item.assetid);
        // if (resp.isSuccess && resp.data!.code == 0) {
        //   SteamInventoryExt ext = resp.data!.data!;
        //   wrapper.ext = ext;
        // }
        ret.add(wrapper);
      }
    }
    return ret;
  }

  Future<InventoryData> fetchInventoryData() async {
    final response =
        await getOpenapi().getSteamInventoryApi().getSteamInventoryValue();
    if (response.isSuccess && response.data!.code == 0) {
      final items = await this.loadData(pageNum: 1);
      return InventoryData(
          total: items.length, value: response.data!.data!.toDouble());
    }
    return InventoryData(total: 0, value: 0);
  }
}

class SteamInventoryPicker extends StatefulWidget with AppbarBuilder {
  final bool enableNavigationBar;

  SteamInventoryPicker({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  _SteamInventoryPickerState createState() => _SteamInventoryPickerState();
}

class _SteamInventoryPickerState extends State<SteamInventoryPicker>
    with StocksBuilder, AutomaticKeepAliveClientMixin {
  final SteamInventoryPickerModel _model = SteamInventoryPickerModel();

  /// 选中条目的口袋
  final Pocket<SteamInventoryWrapper> _pocket = Pocket();

  bool get _allItemPicked =>
      _model.list
              .where((element) => !element.selling && element.cd == null)
              .length ==
          _pocket.count &&
      _pocket.isNotEmpty;

  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: widget.enableNavigationBar
          ? widget.buildAppbar(context, '从steam上架')
          : null,
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: [
          /// 搜索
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

          /// 库存总览
          FutureBuilder<InventoryData>(
            future: _model.fetchInventoryData(),
            builder: _buildStocksSummary,
          ),
          Expanded(
            child: ProviderWidget<SteamInventoryPickerModel>(
              builder: _buildBody,
              model: _model,
              onModelReady: (model) => model.initData(),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStocksSummary(
      BuildContext context, AsyncSnapshot<InventoryData> snapshot) {
    if (snapshot.data != null) {
      return Container(
        height: Dimens.toolbarHeight,
        padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (snapshot.hasError) ...[
              Icon(
                Icons.refresh,
                size: 15,
              ),
              SizedBox(
                width: Dimens.gap_dp8,
              ),
            ],
            RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 13, color: Color(0xFF666666)),
                children: [
                  TextSpan(text: '件数 '),
                  TextSpan(
                    text: "${snapshot.data?.total ?? 0}",
                    style: buildHighlightTextStyle(),
                  ),
                  TextSpan(text: ' 件'),
                  TextSpan(text: '估值 '),
                  TextSpan(
                    text: '¥ ${snapshot.data?.value ?? 0}',
                    style: buildHighlightTextStyle(),
                  ),
                ],
              ),
            ),
            Expanded(child: Container()),
            SteamInventoryFilter(
              initValue: _model.sort,
              onChanged: (value) {
                _model.sort = value ?? 0;
                _model.refreshController.requestRefresh();
              },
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
    return Center(
      child: Text('...'),
    );
  }

  Widget _buildBody(
      BuildContext context, SteamInventoryPickerModel model, Widget? child) {
    Widget? mainWidget = null;
    if (model.list.isNotEmpty) {
      mainWidget = AlignedGridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.symmetric(horizontal: Dimens.gap_dp15),
        crossAxisSpacing: Dimens.gap_dp8,
        mainAxisSpacing: Dimens.gap_dp8,
        itemBuilder: _buildItemWidget,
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
        // 主体列表
        Expanded(
          child: SmartRefresher(
            controller: model.refreshController,
            header: CustomRefreshHeader(),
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
          children: [_buildPickSummary(context)],
        ),
      ],
    );
  }

  Widget? _buildItemWidget(BuildContext context, int index) {
    if (index >= _model.list.length || index < 0) {
      return null;
    }
    SteamInventoryWrapper item = _model.list[index];
    return SteamStockSelectable(
      data: item,
      initValue: _pocket.include(item),
      willConfirm: (select) {
        if (item.selling) {
          toastInfo('该饰品已经上架');
          return false;
        }
        if (item.cd != null) {
          toastInfo('该饰品冷却中');
          return false;
        }
        return !select;
      },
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

  Widget _buildPickSummary(BuildContext context) {
    return Container(
      height: Dimens.toolbarHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Radio(
            activeColor: AppColors.primaryBtnText,
            value: true,
            groupValue: _allItemPicked,
            onChanged: (bool? value) {},
          ),
          TextButton(
            onPressed: () {
              setState(() {
                final canPicked =
                    _model.list.where((element) => !element.selling);
                final pickAll = !_allItemPicked;
                _pocket.removeAll();
                if (pickAll) {
                  _pocket.addAll(canPicked);
                }
              });
            },
            style: ButtonStyle(
              minimumSize: MaterialStateProperty.all(Size(1, 1)),
              padding: MaterialStateProperty.all(EdgeInsets.zero),
            ),
            child: Text(
              (_allItemPicked ? '全不选' : '全选') +
                  '（${_pocket.count}/${_model.list.length}）',
              style: TextStyle(color: AppColors.primaryBtnText),
            ),
          ),
          // ConvenientButton(direction: Axis.horizontal, children: [
          //   Text(
          //     '重置',
          //     style: TextStyle(
          //         color: AppColors.primaryBtnText, fontWeight: FontWeight.w500),
          //   ),
          //   SizedBox(
          //     width: 5,
          //   ),
          //   IconFont(
          //     IconNames.icon_reset,
          //     size: 14,
          //   ),
          // ]),
          Expanded(child: Container()),
          buildConfirmButton(
              text: '上架', onPressed: () => _navigateToConfirmPrice(context)),
          SizedBox(
            width: 16,
          )
        ],
      ),
    );
  }

  _navigateToConfirmPrice(BuildContext context) async {
    if (_pocket.isEmpty) {
      toastInfo('请选择需要上架的饰品');
      return;
    }
    final route = ConfirmPricePageRoute(
      items: _pocket.items,
      onSuccess: () {
        _pocket.removeAll();
        _model.refresh();
      },
    );
    context.router.push(route);
  }

  @override
  bool get wantKeepAlive => true;
}
