import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_order.dart';
import 'package:cs2go_app/pages/level_details/accessory_detail_page.dart';
import 'package:cs2go_app/pages/level_details/model/selling_fixed_filter_model.dart';
import 'package:cs2go_app/pages/level_details/widgets/sell_fixed_filter_btn.dart';
import 'package:cs2go_app/pages/market/model/filter_request_parameters.dart';
import 'package:cs2go_app/provider/game_select.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class TransactionHistoryModel extends ViewStateRefreshListModel<Order> {
  @override
  int get pageSize => 10;
  String? marketHashName;
  String? phase;

  TransactionHistoryModel({this.marketHashName});

  // 设置款式参数，然后进行刷新
  void setFilterParameterWithPhase(String? phaseValue) {
    phase = phaseValue;
    reloadData();
  }

  // 重置筛选条件
  void resetRequestParameter() {
    phase = null;
  }

  void reloadData() {
    list.clear();
    refresh();
    notifyListeners();
  }

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getOrderApi();
    final resp = await api.orderLog(
        marketHashName: marketHashName, phase: phase, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

/// 成交历史子页面
class TransactionHistory extends StatefulWidget {
  const TransactionHistory({Key? key, required this.marketHashName})
      : super(key: key);
  final String? marketHashName;

  @override
  _TransactionHistoryState createState() => _TransactionHistoryState();
}

class _TransactionHistoryState extends State<TransactionHistory> {
  late TransactionHistoryModel _model;

  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  /// 固定筛选项列表
  List<FilterSummary>? _filterList;

  /// 固定筛选器（款式）
  SellingFixedFilterModel? filterPhaseModel;

  late final GlobalKey _filterWidgetKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _model = TransactionHistoryModel(marketHashName: widget.marketHashName);

    // 初始化固定筛选项信息
    _calculation = getFixedFilterData();
  }

  @override
  void didUpdateWidget(covariant TransactionHistory oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_model.marketHashName != widget.marketHashName) {
      _model.marketHashName = widget.marketHashName;
      _model.resetRequestParameter();

      updateFixedFilter();
      getFixedFilterData().then((value) {
        _model.list.clear();
        _model.initData();
      });
    }
  }

  /// 加载固定筛选项数据
  Future<void> getFixedFilterData() async {
    final filterApi = BaseNetWork.instance.openapi.getFilterApi();
    // 筛选项
    final requestFilter = filterApi.getCustomSteamFilter(
        appId: defaultGameSelectStore.currentGame.id,
        scene: SceneEnum.marketSellHistory,
        marketHashName: widget.marketHashName);
    try {
      final response = await requestFilter;
      // 解析筛选项配置
      if (response.data!.code == 0) {
        final data = response.data!.data!.toList();
        _filterList = data;
        updateFixedFilter();
      }
    } catch (e) {
      Log.d(e);
    }
  }

  /// 更新固定筛选项配置
  void updateFixedFilter() {
    SellingFixedFilterModel? tmpFilterModel;
    if (_filterList != null) {
      for (int i = 0; i < _filterList!.length; i++) {
        final element = _filterList![i];
        final List<SellingFixedFilterItemModel> list = [];
        final subList = element.list;

        tmpFilterModel = SellingFixedFilterModel(
            element.name ?? '', element.key ?? '', list);

        if (element.key == keyFilterPhase) {
          analysisSpecialFixedData(subList?.toList(), list);
          final result = dealWithAddAllValueAtFirst(tmpFilterModel, list);
          if (result == true) {
            filterPhaseModel = tmpFilterModel;
          } else {
            filterPhaseModel = null;
          }
        } else {
          continue;
        }
      }
    }
  }

  /// 配置特殊的固定筛选项（在开头添加一个全部）
  bool dealWithAddAllValueAtFirst(SellingFixedFilterModel tmpFilterModel,
      List<SellingFixedFilterItemModel> list) {
    if (list.isEmpty) {
      return false;
    }

    // 添加一个全部磨损在第一个
    list.insert(
        0,
        SellingFixedFilterItemModel(
            name: S.current.all,
            value: '',
            selectBtnShowName: tmpFilterModel.name,
            defaultData: true));

    tmpFilterModel.selectedValue = tmpFilterModel.list.first;
    return true;
  }

  /// 解析特殊的固定筛选器数据（包装了两层）
  /// originalList 原始数据
  /// list 转换后的数据
  analysisSpecialFixedData(
      List<FilterItem>? originalList, List<SellingFixedFilterItemModel> list) {
    if (originalList != null && originalList.isNotEmpty) {
      final subItem = originalList.first;
      list.addAll((subItem.sub?.toList() ?? []).map((p0) =>
          SellingFixedFilterItemModel(
              name: p0.name ?? '', value: p0.value ?? '')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _calculation,
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (snapshot.connectionState == ConnectionState.none ||
            snapshot.connectionState == ConnectionState.waiting) {
          return showPlaceholderLoading(
            context: context,
          );
        } else {
          if (snapshot.hasError || _filterList == null) {
            return showPlaceholderError(
                context: context,
                onTap: () {
                  setState(() {
                    _calculation = getFixedFilterData();
                  });
                });
          } else {
            return Column(
              children: [
                // 有款式才需要展示
                if (filterPhaseModel != null) _initFilterBar(context, null),
                Expanded(
                  child: ProviderWidget<TransactionHistoryModel>(
                    builder: buildBody,
                    model: _model,
                    onModelReady: (model) => model.initData(),
                    autoDispose: true,
                    child: buildBody(context, _model, null),
                  ),
                )
              ],
            );
          }
        }
      },
    );
  }

  /// 初始化筛选器菜单
  Widget _initFilterBar(BuildContext context, Widget? child) {
    return Container(
      color: AppColors.colorFFF,
      child: Column(
        children: [
          // 固定筛选项
          Container(
            height: 30,
            width: double.infinity,
            color: Colors.transparent,
            child: Row(
              children: [
                Expanded(
                    child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // 款式
                      if (filterPhaseModel != null)
                        SellFixedFilterBtn(
                          keyLocation: _filterWidgetKey,
                          model: filterPhaseModel!,
                          onChanged: (value) {
                            _model.setFilterParameterWithPhase(value.value);
                          },
                        ),
                    ],
                  ),
                )),
              ],
            ),
          ),

          /// 辅助固定筛选器列表弹出定位使用
          Container(
            key: _filterWidgetKey,
            height: 0,
          ),
        ],
      ),
    );
  }

  Widget buildBody(
      BuildContext context, TransactionHistoryModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 0,
            thickness: 0.5,
            color: AppColors.dividingGrayLine,
            indent: Dimens.screenPadding,
            endIndent: Dimens.screenPadding,
          ),
          itemBuilder: (context, index) {
            Order item = _model.list[index];
            return buildNode(context, item);
          },
        );
      },
      itemCount: _model.list.length,
      stateModel: _model,
      controller: _model.refreshController,
      onRefresh: _model.refresh,
      onLoading: _model.loadMore,
    );
  }

  Widget buildNode(BuildContext context, Order item) {
    final phaseValue = item.itemPhaseName;
    final showPhaseColor =
        item.itemPhaseColor ?? AppColors.defaultAccessoryAbrasionPhaseColor;
    return InkWell(
      onTap: () {
        final appAsset = item.itemSnap?.appAsset;
        if (appAsset != null && appAsset.isNotEmpty) {
          EventTrackerSelling.clickSellingHistoryItem(item.marketHashName);
          turnToSecondaryDetails(
              context: context,
              appAsset: null,
              hashName: null,
              steamAppAsset: appAsset);
        } else {
          Log.d('成交记录数据无效');
        }
      },
      child: Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.symmetric(
            vertical: 13, horizontal: Dimens.screenPadding),
        child: Row(
          children: <Widget>[
            // 封面
            SizedBox(
              width: AccessoryImageDimens.w152.customFit,
              child: AccessoryImage(
                url: SteamUtils.buildImage(
                  withToken: item.itemSnap?.imgUrl ?? '',
                ),
                appId: item.itemSnap?.appId,
                borderRadius: BorderRadius.all(Radius.circular(4.customFit)),
                aspectRatio: AccessoryImageDimens.ratio_w152,
              ),
            ),
            Gaps.hGap8,
            // 价格
            // Expanded(
            //     child: Text(
            //   item.openPrice.toStringAsFixed(2).insertSymbolAtStart(currency: item.openCurrency),
            //   style: TextStyle(
            //     color: AppColors.primaryYellow,
            //     fontSize: 26.customFit,
            //   ),
            // )),
            Expanded(
                child: Container(
              constraints: BoxConstraints(
                  minHeight: AccessoryImageDimens.hW152.customFit),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.openPrice
                        .toStringAsFixed(2)
                        .insertSymbolAtStart(currency: item.openCurrency),
                    style: TextStyle(
                      color: AppColors.primaryYellow,
                      fontSize: 26.customFit,
                    ),
                  ),
                  // 款式
                  if (phaseValue != null && phaseValue.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 1, horizontal: 3),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.fromHex(showPhaseColor), width: 1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        phaseValue,
                        style: TextStyle(
                            fontSize: 9,
                            color: AppColors.fromHex(showPhaseColor)),
                      ),
                    )
                ],
              ),
            )),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  (item.type == 3 || item.type == 6)
                      ? S.current.commonBtnTitleSell
                      : ((item.type == 5)
                          ? S.current.commonBtnTitleSupply
                          : S.current.other),
                  style: TextStyle(
                    color: AppColors.color333,
                    fontWeight: fontWeightBold,
                    fontSize: 28.customFit,
                  ),
                ),
                Gaps.vGap5,
                Text(
                  item.createTime.formattedByYYYYMMDD,
                  style: TextStyle(
                    color: AppColors.color999,
                    fontSize: 24.customFit,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
