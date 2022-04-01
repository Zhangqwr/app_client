import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/events/login_event.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/events/offline_selling_event.dart';
import 'package:cs2go_app/events/online_selling_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/shop/widgets/shop_state.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_filter.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/utils/response_checker.dart';
import 'package:cs2go_app/widgets/button/border_button.dart';
import 'package:cs2go_app/widgets/button/positive_button.dart';
import 'package:cs2go_app/widgets/convenient_button.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/refresher.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:openapi/openapi.dart';
import 'package:rxdart/rxdart.dart';

import 'model/selling_inventory.dart';
import 'model/selling_stock_page_model.dart';

/// 正在售卖页面
class SellingStockPage extends StatefulWidget with AppbarBuilder {
  final bool enableNavigationBar;

  SellingStockPage({Key? key, this.enableNavigationBar = false})
      : super(key: key);

  @override
  _SellingStockPageState createState() => _SellingStockPageState();
}

class _SellingStockPageState extends State<SellingStockPage>
    with StocksBuilder, AutomaticKeepAliveClientMixin {
  /// 数据中心
  final SellingStockPageModel _model = SellingStockPageModel();

  /// 选中条目的口袋
  final Pocket<SellingInventory> _pocket = Pocket();

  bool get _allItemPicked =>
      _model.list.length == _pocket.count && _pocket.isNotEmpty;

  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  /// 是否正在请求下架
  final BehaviorSubject<bool> _dialogActionsEnabled =
      BehaviorSubject<bool>.seeded(true);

  /// 动态改变确认下架弹窗内容
  final _dialogConfirmContent = BehaviorSubject<Widget>.seeded(
    AppDialogAction.buildConfirmWidget(),
  );

  StreamSubscription<OnlineSellingEvent>? _onlineSubscription;
  StreamSubscription<LoginEvent>? _loginSubscription;

  /// 监听改价成功通知
  late final StreamSubscription<ModifyPriceEvent> _changeStream;

  @override
  void initState() {
    super.initState();
    _onlineSubscription = eventBusUtil.on<OnlineSellingEvent>((event) {
      _pocket.removeAll();
      _model.refresh();
      setState(() {});
    });
    _loginSubscription = eventBusUtil.on<LoginEvent>((event) {
      _pocket.removeAll();
      _model.refresh();
      setState(() {});
    });

    _changeStream = eventBusUtil.on((event) async {
      _pocket.removeAll();
      _model.refresh();
    });
  }

  @override
  void dispose() {
    _onlineSubscription?.cancel();
    _loginSubscription?.cancel();
    _changeStream.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final safeAreaPadding = MediaQuery.of(context).padding;
    return Scaffold(
      appBar: widget.enableNavigationBar
          ? widget.buildAppbar(context, S.current.selling)
          : null,
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: [
          Row(
            children: [
              const ShopState(
                padding: EdgeInsets.only(
                  left: Dimens.gap15,
                  top: Dimens.gap10,
                  bottom: Dimens.gap10,
                ),
              ),

              /// 搜索入口
              Expanded(
                child: SearchWidget(
                  controller: _searchController,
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
          FutureBuilder<CountValueData>(
            future: _model.fetchInventoryData(),
            builder: _buildStocksSummary,
          ),
          Expanded(
            child: Refresher<SellingInventory, SellingStockPageModel>(
              model: _model,
              builder: (BuildContext context, SellingStockPageModel model) {
                return AlignedGridView.count(
                  crossAxisCount: 2,
                  itemCount: model.list.length,
                  padding: EdgeInsets.only(
                    left: Dimens.gap15,
                    right: Dimens.gap15,
                    bottom: safeAreaPadding.bottom > 0
                        ? safeAreaPadding.bottom
                        : Dimens.gap15,
                  ),
                  crossAxisSpacing: Dimens.gap8,
                  mainAxisSpacing: Dimens.gap8,
                  itemBuilder: _buildItemWidget,
                );
              },
              onRefresh: _onRefresh,
            ),
          ),
          ProviderWidget<SellingStockPageModel>(
            builder: (BuildContext context, SellingStockPageModel model,
                Widget? child) {
              if (_pocket.isNotEmpty) {
                return SafeAreaBar(
                  color: AppColors.barBackground,
                  children: [
                    _buildPickSummary(context),
                  ],
                );
              }
              return Container();
            },
            model: _model,
          ),
        ],
      ),
    );
  }

  Widget _buildStocksSummary(
      BuildContext context, AsyncSnapshot<CountValueData> snapshot) {
    CountValueData? data = snapshot.data;
    return Container(
      height: Dimens.toolbarHeight,
      padding: const EdgeInsets.symmetric(horizontal: Dimens.gap16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
              children: [
                TextSpan(text: '${S.current.sellingThird} '),
                TextSpan(
                  text: '${data?.count ?? '-'}',
                  style: buildHighlightTextStyle(),
                ),
                const TextSpan(text: '  '),
                TextSpan(text: '${S.current.preIncome} '),
                TextSpan(
                  text: data?.value.toStringAsFixed(2).insertSymbolAtStart() ??
                      '-',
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
        ],
      ),
    );
  }

  Widget? _buildItemWidget(BuildContext context, int index) {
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

  Widget _buildPickSummary(BuildContext context) {
    double selectSize = 18;
    return SizedBox(
      height: Dimens.toolbarHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ConvenientButton(
            direction: Axis.horizontal,
            children: [
              const SizedBox(
                width: Dimens.gap15,
              ),
              if (_allItemPicked)
                IconFont(
                  IconNames.icon_select,
                  size: selectSize,
                )
              else
                Container(
                  width: selectSize,
                  height: selectSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(selectSize / 2),
                    border: Border.all(
                      color: AppColors.darkerText,
                    ),
                  ),
                ),
              const SizedBox(
                width: Dimens.gap5,
              ),
              Text(
                '${S.current.allSelect}（${_pocket.count}/${_model.total}）',
                style: const TextStyle(
                  fontSize: 13,
                ),
              ),
            ],
            onTap: () {
              setState(() {
                _pocket.removeAll();
                _pocket.addAll(_model.list);
              });
            },
          ),
          // ConvenientButton(direction: Axis.horizontal, children: [
          //   Text(
          //     '重置',
          //     style: TextStyle(
          //       color: AppColors.primaryYellowText,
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
          const Spacer(),
          // buildCancelButton(
          //   text: S.current.commonBtnTitleCancel,
          //   onPressed: () {
          //     _pocket.removeAll();
          //     setState(() {});
          //   },
          // ),
          const SizedBox(
            width: 13,
          ),
          BorderButton(
            text: S.current.commonBtnTitleChangePrice,
            onPressed: () => _navigateToModifyPrice(context),
          ),
          const SizedBox(
            width: 13,
          ),
          PositiveButton(
            text: S.current.downTheShelves,
            onPressed: () => _confirmOffline(context),
          ),
          const SizedBox(
            width: 13,
          ),
        ],
      ),
    );
  }

  _navigateToModifyPrice(BuildContext context) async {
    if (_pocket.isEmpty) {
      toastInfo(S.current.selectNeedChangePriceGoods);
      return;
    }

    /// 重新将提供价格设置为我的售价
    for (var element in _pocket.items) {
      element.offer = element.price;
    }
    final route = ModifyPricePageRoute(
      items: _pocket.items,
    );
    context.router.push(route);
  }

  /// 搜索关键词变化
  _onKeywordChanged(String? keyword) {
    if (keyword == null) {
      return;
    }
    _searchController.text = keyword;
    _pocket.removeAll();
    _model.keyword = _searchController.text;
    _model.refresh();
  }

  _onRefresh() {
    _pocket.removeAll();
    setState(() {});
  }

  /// 下架
  _confirmOffline(BuildContext context) {
    if (_pocket.isEmpty) {
      toastInfo(S.current.selectDownTheShelvesGoods);
      return;
    }
    AppDialog(
      barrierDismissible: false,
      title: S.current.downTheShelvesConfirm,
      content: S.current
          .confirmDownTheShelvesSelectedGoods(_pocket.count.toString()),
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
              Response<PackInt> response = await BaseNetWork.instance.openapi
                  .getMarketApi()
                  .itemsOffline(
                    marketsOffIn:
                        MarketsOffIn((m) => m.data = ListBuilder(data)),
                  );

              _dialogActionsEnabled.add(true);
              _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());

              /// 请求没有成功
              if (!response.isSuccess) {
                toastInfo(response.statusMessage ?? S.current.unknownError);
                return;
              }

              /// 请求成功，业务失败
              else if (response.data!.code != 0) {
                toastInfo(response.data!.msg!);
                return;
              }

              context.router.pop();
              _presentOfflineSuccess(response.data!.data!);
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

  /// 提示下架全部成功
  _presentOfflineSuccess(int successCount) {
    AppDialog(
      title: S.current.downTheShelves,
      content: S.current.successDownTheShelvesResultNumberNotice(
          successCount, _pocket.count - successCount),
      delayed: AppDialog.defaultDelay,
      actions: [
        AppDialogAction.confirm(
          title: S.current.close,
          onTap: () => Navigator.pop(context),
        )
      ],
    ).present(context).then((value) {
      eventBusUtil.emit(OfflineSellingEvent());
      _pocket.removeAll();
      _model.refresh();
      setState(() {});
    });
  }

  @override
  bool get wantKeepAlive => true;
}
