import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:built_collection/built_collection.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/dialogs/inventory_offline_confirm_dialog.dart';
import 'package:cs2go_app/dialogs/inventory_offline_success_dialog.dart';
import 'package:cs2go_app/events/hidden_overlay_event.dart';
import 'package:cs2go_app/events/offline_selling_event.dart';
import 'package:cs2go_app/events/online_selling_event.dart';
import 'package:cs2go_app/extensions/object.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/mixins/selling_price_observer_mixin.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/pages/shop/widgets/shop_state.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/model/pocket.dart';
import 'package:cs2go_app/pages/stocks/widgets/count_value.dart';
import 'package:cs2go_app/pages/stocks/widgets/picker_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/safe_area_bar.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_filter.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_inventory_filter_widget.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/stocks_builder.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/overlay/overlay.dart';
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
    with
        StocksBuilder,
        AutomaticKeepAliveClientMixin,
        UserObserverMixin,
        SellingPriceObserverMixin {
  /// 数据中心
  late final SellingStockPageModel _model = SellingStockPageModel()
    ..afterRefresh = _afterRefresh
    ..afterLoadMore = _afterLoadMore;

  Future<CountValueData>? _summaryFuture;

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
  StreamSubscription<HiddenOverlayEvent>? _hiddenOverlaySubscription;

  /// 监听改价成功通知
  late final GlobalKey _summaryWidgetKey = GlobalKey();
  AppOverlay? _overlay;

  final StreamController<int> _reloadShopController =
      StreamController.broadcast();

  @override
  onUserLogin(LoginData user) {
    _searchController.text = '';
    _model.keyword = _searchController.text;
    _pocket.removeAll();
    _model.refresh();
    _summaryFuture = _model.fetchInventoryData();
    _reloadShopController.add(0);
    setState(() {});
  }

  @override
  onSellingPriceChanged() {
    _pocket.removeAll();
    _summaryFuture = _model.fetchInventoryData();
    _model.refresh();
    setState(() {});
  }

  _afterRefresh() {
    _afterDataChange();
  }

  _afterLoadMore() {
    _afterDataChange();
  }

  _afterDataChange() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _summaryFuture = _model.fetchInventoryData();
    _onlineSubscription = eventBusUtil.on<OnlineSellingEvent>((event) {
      _pocket.removeAll();
      _model.refresh();
      _summaryFuture = _model.fetchInventoryData();
      _reloadShopController.add(0);
      setState(() {});
    });

    _hiddenOverlaySubscription = eventBusUtil.on<HiddenOverlayEvent>((e) {
      _checkIfNeedsDismissOverlay();
    });
  }

  @override
  void dispose() {
    _onlineSubscription?.cancel();
    _hiddenOverlaySubscription?.cancel();
    super.dispose();
  }

  /// 搜索关键词变化
  _onKeywordChanged(String? keyword) {
    if (keyword == null) {
      return;
    }
    _searchController.text = keyword;
    _pocket.removeAll();
    _model.keyword = _searchController.text;
    _model.clearListData();
    _model.refresh();
  }

  _onRefresh() {
    _summaryFuture = _model.fetchInventoryData();
    _reloadShopController.add(0);
    _pocket.removeAll();
    setState(() {});
  }

  /// 默认排序，价格排序
  _onQuickFilterClick() {
    RenderBox renderBox =
        _summaryWidgetKey.currentContext?.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    _overlay = AppOverlay(
      onBackgroundTap: () {
        _checkIfNeedsDismissOverlay();
      },
      insets: EdgeInsets.only(top: offset.dy),
      builder: (BuildContext context) {
        return SteamInventoryFilter(
          defaultValue: _model.sort,
          onChanged: (v) {
            if (v == _model.sort) {
              return;
            }
            _checkIfNeedsDismissOverlay();
            _model.sort = v;
            _model.clearListData();
            _model.refresh();
            setState(() {});
          },
        );
      },
    );
    _overlay?.present(context);
  }

  _checkIfNeedsDismissOverlay() {
    _overlay?.dismiss();
    _overlay = null;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final safeAreaPadding = MediaQuery.of(context).padding;
    return AbsorbPointer(
      absorbing: _model.isBusy,
      child: Scaffold(
        appBar: widget.enableNavigationBar
            ? widget.buildAppbar(context, S.current.selling)
            : null,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              height: Dimens.toolbarHeight,
              child: Row(
                children: [
                  ShopState(
                    padding: const EdgeInsets.only(
                      left: Dimens.gap15,
                      top: Dimens.gap10,
                      bottom: Dimens.gap10,
                    ),
                    reload: _reloadShopController,
                  ),

                  /// 搜索入口
                  Expanded(
                    child: SearchWidget(
                      controller: _searchController,
                      onEditingClick: (value) {
                        _checkIfNeedsDismissOverlay();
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
            FutureBuilder<CountValueData>(
              future: _summaryFuture,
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
                      const Divider(
                        height: 1,
                      ),
                    ],
                  );
                }
                return Container();
              },
              model: _model,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStocksSummary(
      BuildContext context, AsyncSnapshot<CountValueData> snapshot) {
    CountValueData? data = snapshot.data;
    return Container(
      key: _summaryWidgetKey,
      height: 39,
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
          InkWell(
            child: SteamInventoryFilterWidget(
              value: _model.sort,
            ),
            onTap: () {
              _onQuickFilterClick();
            },
          ),
          // SteamInventoryFilter(
          //   initValue: _model.sort,
          //   onChanged: (value) {
          //     _model.sort = value ?? 0;
          //     _model.refreshController.requestRefresh();
          //   },
          // ),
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

      /// 正在售卖的都是可用的
      usable: true,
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
    return PickerBar(
      picked: _pocket.count,
      total: _model.total,
      allPicked: _allItemPicked,
      forOnline: false,
      onPickAll: () {
        if (_allItemPicked) {
          return;
        }
        setState(() {
          _pocket.removeAll();
          _pocket.addAll(_model.list);
        });
      },
      onModifyPrice: () {
        _navigateToModifyPrice(context);
      },
      onOffline: () {
        _confirmOffline(context);
      },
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

  /// 下架
  _confirmOffline(BuildContext context) async {
    if (_pocket.isEmpty) {
      toastInfo(S.current.selectDownTheShelvesGoods);
      return;
    }
    await presentInventoryOfflineConfirmDialog(
      context,
      count: _pocket.count,
      cancelEnabled: _dialogActionsEnabled,
      confirmContent: _dialogConfirmContent,
      onConfirm: () async {
        try {
          /// 禁止状态点击无效
          if (_dialogActionsEnabled.value == false) {
            return;
          }
          _dialogActionsEnabled.add(false);
          _dialogConfirmContent.add(AppDialogAction.buildLoadingWidget());

          /// 准备下架数据
          final data = _pocket.items.map((e) => e.appAsset);
          Response<PackInt> response =
              await BaseNetWork.instance.openapi.getMarketApi().itemsOffline(
                    appAssetsOffIn:
                        AppAssetsOffIn((m) => m.data = ListBuilder(data)),
                  );

          _dialogActionsEnabled.add(true);
          _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());

          /// 请求成功，业务失败
          if (response.data!.code != 0) {
            toastInfo(response.data!.msg!);
            return;
          }

          AppDialog.dismiss(context);
          _presentOfflineSuccess(response.data!.data!);
        } catch (e) {
          toastInfo(e.asErrorString());
          _dialogActionsEnabled.add(true);
          _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());
        }
      },
    );

    _dialogActionsEnabled.add(true);
    _dialogConfirmContent.add(AppDialogAction.buildConfirmWidget());
  }

  /// 提示下架全部成功
  _presentOfflineSuccess(int successCount) {
    presentInventoryOfflineSuccessDialog(
      context,
      success: successCount,
      expect: _pocket.count,
    ).then((value) {
      eventBusUtil.emit(OfflineSellingEvent());
      _pocket.removeAll();
      _model.refresh();
      _summaryFuture = _model.fetchInventoryData();
      setState(() {});
    });
  }

  @override
  bool get wantKeepAlive => true;
}
