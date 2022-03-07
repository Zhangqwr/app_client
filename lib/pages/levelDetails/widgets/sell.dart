import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/pages/levelDetails/widgets/sell_price_filter.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/app_dialog.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class SellListModel extends ViewStateRefreshListModel<SteamItem> {
  @override
  String? marketHashName;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  @override
  Future<List<SteamItem>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMarketApi();
    Response<PageSteamItem> resp = await api.filterItem(
        marketHashName: marketHashName, orderBy: sort, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

class buildItemSell extends StatefulWidget {
  const buildItemSell({Key? key, required this.marketHashName})
      : super(key: key);

  final String marketHashName;

  @override
  _buildItemSellState createState() => _buildItemSellState();
}

class _buildItemSellState extends State<buildItemSell> {
  SellListModel _model = SellListModel();

  @override
  void initState() {
    super.initState();
    _model.marketHashName = widget.marketHashName;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SellPriceFilter(
              onChanged: (value) {
                _model.sort = value ?? 0;
                _model.refreshController.requestRefresh();
              },
            ),
            // SellAbrasionFilter(
            //   onChanged: (value) {
            //     print(value);
            //   },
            // ),
            Spacer(),
            IconButton(
              icon: IconFont(
                IconNames.icon_bianzu,
                size: 16,
              ),
              onPressed: () {},
            ),
          ],
        ),
        Expanded(
          child: Scaffold(
            body: ProviderWidget<SellListModel>(
              builder: buildBody,
              model: _model,
              onModelReady: (model) => model.initData(),
              autoDispose: true,
              child: buildBody(context, _model, null),
            ),
          ),
        )
      ],
    );
  }

  Widget buildBody(BuildContext context, SellListModel _model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          padding: const EdgeInsets.all(10.0),
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            SteamItem item = _model.list[index];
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

  Widget buildNode(BuildContext context, SteamItem item) {
    return Container(
      child: InkWell(
        onTap: () {
          NavigatorUtils.push(
            context,
            SecondaryDetailsRoute(goodsId: item.id),
          );
        },
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.all(const Radius.circular(6)),
                        image: DecorationImage(
                          image: ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 74,
                      width: 103,
                      alignment: Alignment.center,
                      child: NetImage(
                        height: 60,
                        url: SteamUtils.buildImage(
                          withToken: item.showIconUrl,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              '￥' + item.steamPrice.toString(),
                              style: const TextStyle(
                                color: Color(0xFFFFBB34),
                                fontSize: 17,
                              ),
                            ),
                          ),
                          // Row(
                          //   children: [
                          //     SizedBox(
                          //       // margin: const EdgeInsets.only(
                          //       //   left: 10,
                          //       //   right: 5,
                          //       // ),
                          //       width: 20,
                          //       height: 20,
                          //       child: ClipOval(
                          //         child: NetImage(
                          //           fit: BoxFit.cover,
                          //           placeholder: Assets.images.my.defaultAvatar,
                          //           url: item.userAvatar.toString(),
                          //         ),
                          //       ),
                          //     ),
                          //     Padding(
                          //       padding: const EdgeInsets.only(left: 8.0),
                          //       child: Text(item.userName.toString()),
                          //     )
                          //   ],
                          // )
                        ],
                      ),
                    )
                  ],
                ),
                YellowButtonWidget(
                  text: '购买',
                  width: 50,
                  height: 30,
                  onPressed: () {
                    openPayView(
                        context: context,
                        amount: item.steamPrice.toString(),
                        OnPay: (String payType) async {
                          var ret = await buyMarket(payType, item.id);
                          if (ret != null) {
                            _model.refresh();
                            Navigator.pop(context, false);
                            AppDialog(
                              title: '支付成功',
                              contentWidgets: [
                                Center(
                                  child: Text(
                                    '向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。',
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              ],
                              actions: [
                                AppDialogAction.confirm(
                                  title: '发起报价',
                                  onTap: () async {
                                    Navigator.pop(context, false);
                                    // final api = getOpenapi().getMarketApi();
                                    // Response<PackBool> resp =
                                    //     await api.confirmTrade(
                                    //   confirmTrade:
                                    //       ConfirmTrade((b) => b..orderId = ret),
                                    // );
                                    // if (resp.statusCode == 200 &&
                                    //     resp.data!.code == 0) {
                                    //   Navigator.pop(context, false);
                                    //   AppDialog(
                                    //     title: '报价发送成功',
                                    //     contentWidgets: [
                                    //       Center(
                                    //         child: Text(
                                    //           '请等待卖家回应报价，后续无需再确认。',
                                    //           textAlign: TextAlign.center,
                                    //         ),
                                    //       )
                                    //     ],
                                    //     actions: [
                                    //       AppDialogAction.cancel(
                                    //         title: '关闭',
                                    //         onTap: () {
                                    //           Navigator.pop(context, false);
                                    //         },
                                    //       ),
                                    //       AppDialogAction.confirm(
                                    //         title: '查看订单',
                                    //         onTap: () {
                                    //           Navigator.pop(context, false);
                                    //           NavigatorUtils.push(
                                    //               context,
                                    //               BuyLogPageRoute(
                                    //                   orderStatus: 2));
                                    //         },
                                    //       ),
                                    //     ],
                                    //   )
                                    //       .present(context)
                                    //       .then((v) => print('你点击了$v'));
                                    // }
                                  },
                                ),
                              ],
                            ).present(context).then((v) => Flog('你点击了$v'));
                          } else {
                            // 购买失败
                            toastInfo('购买失败');
                          }
                        });
                  },
                ),
              ],
            ),

            /// 磨损、印花
            // Row(
            //   children: [
            //     Flexible(
            //       flex: 1,
            //       child: AccessoryAbrasion(
            //         value: item.exteriorValue != null
            //             ? item.exteriorValue!.toDouble()
            //             : 0,
            //         enableText: true,
            //       ),
            //     ),
            //     Expanded(
            //       flex: 1,
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.end,
            //         children: getPrintingList(item.stickerJson.toList()),
            //       ),
            //     )
            //   ],
            // ),
            // 分割线
            const Divider(height: 26, thickness: 0.4),
          ],
        ),
      ),
    );
  }

  List<Widget> getPrintingList(List<SteamInventorySticker> printingData) {
    return printingData.map((item) => getItemContainer(item)).toList();
  }

  Widget getItemContainer(SteamInventorySticker item) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Column(
        children: [
          Image.asset(
            item.img.toString(),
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
    );
  }
}
