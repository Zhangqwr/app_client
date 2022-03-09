import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/order_enum_constants.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/myself/buy_log_filter.dart';
import 'package:cs2go_app/pages/search/components/search_widget.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/build_universal_widget.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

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
        keyword: keyword,
        page: pageNum,
        size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

// 购买记录初始化类型
enum PurchaseRecordFilterType {
  all, // 全部
  waitPay, // 等待付款
  waitOffer, // 等待报价
  waitReceive, // 等待收货
  tradeSuccess, // 交易成功
  tradeEnd, // 交易结束
}

extension PurchaseRecordFilterTypeStatus on PurchaseRecordFilterType {
  // 获取对应类型的请求参数
  static int getStatusValue(PurchaseRecordFilterType index) {
    switch (index) {
      case PurchaseRecordFilterType.all:
        return 0;
      case PurchaseRecordFilterType.waitPay:
        return 1;
      case PurchaseRecordFilterType.waitOffer:
        return 3;
      case PurchaseRecordFilterType.waitReceive:
        return 0;
      case PurchaseRecordFilterType.tradeSuccess:
        return 0;
      case PurchaseRecordFilterType.tradeEnd:
        return 0;
    }
  }

  // 获取对应类型的请求参数
  static String getShowTitleValue(PurchaseRecordFilterType index) {
    switch (index) {
      case PurchaseRecordFilterType.all:
        return '全部';
      case PurchaseRecordFilterType.waitPay:
        return '等待支付';
      case PurchaseRecordFilterType.waitOffer:
        return '等待报价';
      case PurchaseRecordFilterType.waitReceive:
        return '等待收货';
      case PurchaseRecordFilterType.tradeSuccess:
        return '交易成功';
      case PurchaseRecordFilterType.tradeEnd:
        return '交易结束';
    }
  }
}

class BuyLogPage extends StatefulWidget {
  const BuyLogPage({Key? key, required this.orderFilterType}) : super(key: key);
  final PurchaseRecordFilterType orderFilterType;

  @override
  _BuyLogPageState createState() => _BuyLogPageState();
}

sendSteamTradeOffer(BuildContext context, Order item) {
  // senderTradeUrl
  String title = Uri.encodeComponent("STEAM");
  String url = Uri.encodeComponent(item.senderTradeUrl!);
  NavigatorUtils.push(
      context, WebViewPageRoute(title: title, url: url, token: null,initialCookies: SteamUtils.getSteamCookies()));
}

String expireTimer(Order item) {
  DateTime? expireTime = item.expireTime?.toLocal();
  DateTime now = DateTime.now();
  Duration? duration = expireTime?.difference(now);
  String rs = "";
  if (duration != null) {
    if (duration.inDays > 0) {
      rs = rs + duration.inDays.toString() + "天";
    }
    if (duration.inHours > 0) {
      rs = rs + duration.inHours.toString() + ":";
    }
    if (duration.inMinutes > 0) {
      rs = rs + duration.inMinutes.toString() + ":";
    }
    if (duration.inSeconds > 0) {
      rs =
          rs + (duration.inSeconds - (duration.inMinutes * 60)).toString() + "";
    }
  }
  return rs;
}

class _BuyLogPageState extends State<BuyLogPage> {
  BuyLogModel model = BuyLogModel();

  // 当前选中的筛选类型
  PurchaseRecordFilterType currentSelectedFilterType =
      PurchaseRecordFilterType.all;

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
  void configFilterType(PurchaseRecordFilterType type) {
    currentSelectedFilterType = type;
    model.orderStatus = PurchaseRecordFilterTypeStatus.getStatusValue(
        currentSelectedFilterType);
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
      body: Column(
        children: <Widget>[
          Container(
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
                ProviderWidget<BuyLogModel>(
                  builder: buildBuyLog,
                  model: model,
                  onModelReady: (model) => model.initData(),
                  autoDispose: true,
                  child: buildBuyLog(context, model, null),
                ),
                if (showFilterTypeView)
                  BuyLogFilter(
                    currentSelectedFilterType: currentSelectedFilterType,
                    onSelected: (PurchaseRecordFilterType item) {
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
          itemCount: model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Order item = model.list[index];

            return GestureDetector(
              onTap: () {
                NavigatorUtils.push(
                    context, OrderDetailPageRoute(orderId: item.orderId));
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
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: '暂无订单',
    );
  }
}

Widget buildNode(BuildContext context, Order item) {
  List<Widget> itemRightWidgets = [
    Text(
      expireTimer(item),
      style: TextStyle(
        fontSize: 12,
        color: AppColors.fromHex("#666666"),
      ),
    ),
    Text(
      OrderEnumConstants.orderBuyerTips[item.orderStatus!],
      style: TextStyle(
        fontSize: 12,
        color: AppColors.fromHex("#666666"),
      ),
    ),
  ];

  if (OrderEnumConstants.orderOperationTexts[item.orderStatus!] != "") {
    itemRightWidgets.add(
      YellowButtonWidget(
        text: OrderEnumConstants.orderOperationTexts[item.orderStatus!],
        width: 30,
        height: 30,
        onPressed: () {
          switch (item.orderStatus!) {
            case 1:
              break;
            case 2:
              sendSteamTradeOffer(context, item);
              break;
            case 3:
              break;
            case 4:
              break;
            case 5:
              break;
            case 6:
              break;
            default:
              break;
          }
        },
      ),
    );
  }
  List<Widget> itemWidgets = [
    // 物品图
    Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        image: DecorationImage(
          image: ExactAssetImage(Assets.images.itemBg.path),
          fit: BoxFit.fill,
        ),
      ),
      height: 72,
      width: 110,
      alignment: Alignment.center,
      child: NetImage(
        height: 87,
        url: SteamUtils.buildImage(
          withToken: item.itemIcon.toString(),
        ),
      ),
    ),
    Expanded(
      flex: 1,
      child: Container(
        height: 66,
        margin: const EdgeInsets.only(left: 7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.itemName.toString(),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.fromHex("#14191E"),
              ),
            ),
            Text(
              '￥' + item.amount.toString(),
              style: TextStyle(
                fontSize: 13,
                color: AppColors.fromHex("#FFBB34"),
              ),
            ),
          ],
        ),
      ),
    ),
    Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: itemRightWidgets,
      ),
    )
  ];

  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.createTime.toLocal().toString().split(".")[0],
              style: TextStyle(
                fontSize: 13,
                color: AppColors.fromHex("#666666"),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Row(
                children: itemWidgets,
              ),
            ),
            Row(
              children: [
                item.exteriorValue != null
                    ? Flexible(
                        flex: 1,
                        child: AccessoryAbrasion(
                          value: item.exteriorValue!.toDouble(),
                          enableText: true,
                        ),
                      )
                    : Container(),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Column(
                          children: [
                            Image.asset(
                              Assets.images.printing.path,
                              height: 18,
                            ),
                            const Text(
                              '100%',
                              style: TextStyle(
                                color: Color(0xFF666666),
                                fontSize: 10,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
