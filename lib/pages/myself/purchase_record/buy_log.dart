import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/order/order_utils.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'buy_log_filter.dart';
import 'buy_log_list_item.dart';

class BuyLogModel extends ViewStateRefreshListModel<Order> {
  int orderStatus = 0; // 默认全部

  /// 搜索关键字
  String? keyword;

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getOrderApi();
    //final int status = 0; // int | null/不传:全部,1待支付,等待,2待发货，待打款,3待收货,4已完成,5发货失败，打款失败,6超时取消
    Response<PageOrder> resp = await api.buyOrderLog(
        status: orderStatus > 0 ? orderStatus : null,
        // 本地用0表示全部，接口status为0时传null
        keyword: keyword,
        page: pageNum,
        size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}
//
// // 购买记录初始化类型
// enum PurchaseRecordFilterType {
//   all, // 全部
//   waitPay, // 等待付款
//   waitOffer, // 等待报价
//   waitSend, // 等待发货
//   tradeSuccess, // 购买成功
//   tradeError, // 购买失败
// }
//
// extension PurchaseRecordFilterTypeStatus on PurchaseRecordFilterType {
//   // 获取对应类型的请求参数
//   static int getStatusValue(PurchaseRecordFilterType index) {
//     switch (index) {
//       case PurchaseRecordFilterType.all:
//         return 0;
//       case PurchaseRecordFilterType.waitPay:
//         return 1;
//       case PurchaseRecordFilterType.waitOffer:
//         return 3;
//       case PurchaseRecordFilterType.waitSend:
//         return 0;
//       case PurchaseRecordFilterType.tradeSuccess:
//         return 0;
//       case PurchaseRecordFilterType.tradeError:
//         return 0;
//     }
//   }
//
//   // 获取对应类型的请求参数
//   static String getShowTitleValue(PurchaseRecordFilterType index) {
//     switch (index) {
//       case PurchaseRecordFilterType.all:
//         return '全部';
//       case PurchaseRecordFilterType.waitPay:
//         return '等待支付';
//       case PurchaseRecordFilterType.waitOffer:
//         return '等待报价';
//       case PurchaseRecordFilterType.waitSend:
//         return '等待发货';
//       case PurchaseRecordFilterType.tradeSuccess:
//         return '购买成功';
//       case PurchaseRecordFilterType.tradeError:
//         return '购买失败';
//     }
//   }
// }

class BuyLogPage extends StatefulWidget {
  const BuyLogPage({Key? key, required this.orderFilterType}) : super(key: key);
  final OrderStatusEnum orderFilterType;

  @override
  _BuyLogPageState createState() => _BuyLogPageState();
}

class _BuyLogPageState extends State<BuyLogPage> {
  BuyLogModel model = BuyLogModel();

  // 购买记录筛选项
  final List<OrderStatusEnum> filterLists = [
    OrderStatusEnum.none,
    OrderStatusEnum.waitPay,
    OrderStatusEnum.waitConfirmSendOffer,
    OrderStatusEnum.waitSend,
    OrderStatusEnum.tradeSuccess,
    OrderStatusEnum.tradeError
  ];

  // 当前选中的筛选类型
  OrderStatusEnum currentSelectedFilterType = OrderStatusEnum.none;

  // 显示筛选类型视图
  bool showFilterTypeView = false;

  /// 搜索控制器
  late final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    configFilterType(widget.orderFilterType);
  }

  @override
  void dispose() {
    super.dispose();
  }

  /*
  配置筛选条件
   */
  void configFilterType(OrderStatusEnum type) {
    currentSelectedFilterType = type;
    model.orderStatus = currentSelectedFilterType.statusCode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("购买记录"),
        elevation: 0.0,
        centerTitle: true,
        actions: [
          buildAppBarActionBtnOffer(context),
        ],
      ),
      backgroundColor: AppColors.appBackground,
      body: Column(
        children: <Widget>[
          SizedBox(
            height: 54,
            child: Row(
              children: [
                Expanded(
                  child: SearchWidget(
                    controller: _searchController,
                    onEditingClick: (value) {
                      NavigatorUtils.push<String>(context,
                              SearchIndexPageRoute(getKeyWorkResult: true))
                          .then((value) {
                        if (value == null) {
                          return;
                        }
                        _searchController.text = value;
                        model.keyword = _searchController.text;
                        model.refresh();
                      });
                    },
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      showFilterTypeView = !showFilterTypeView;
                    });
                  },
                  icon: IconFont(
                    IconNames.icon_screen,
                    size: 12,
                    color: showFilterTypeView ? '#FFBB34' : "#666666",
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                // 记录列表
                ProviderWidget<BuyLogModel>(
                  builder: buildBuyLog,
                  model: model,
                  onModelReady: (model) => model.initData(),
                  autoDispose: true,
                  child: buildBuyLog(context, model, null),
                ),
                // 记录类型筛选器
                if (showFilterTypeView)
                  BuyLogFilter(
                    lists: filterLists,
                    currentSelectedFilterType: currentSelectedFilterType,
                    onSelected: (OrderStatusEnum item) {
                      setState(() {
                        showFilterTypeView = false;
                        configFilterType(item);
                        model.refresh();
                      });
                    },
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildBuyLog(BuildContext context, BuyLogModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Order item = model.list[index];

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                NavigatorUtils.push(
                    context, OrderDetailPageRoute(orderId: item.orderId));
              },
              child: BuyLogListItem(
                item: item,
              ),
            );
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: '暂无订单',
    );
  }
}
