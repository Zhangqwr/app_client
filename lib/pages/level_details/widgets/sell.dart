import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/requirement_checker/requirement_checker.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

class SellListModel extends ViewStateRefreshListModel<Market> {
  String? marketHashName;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  @override
  Future<List<Market>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getMarketApi();
    Response<PageMarket> resp = await api.filterMarket(
        marketHashName: marketHashName, orderBy: sort, size: 10);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.toList();
    }
    return [];
  }
}

class BuildItemSell extends StatefulWidget {
  const BuildItemSell({Key? key, required this.marketHashName})
      : super(key: key);

  final String marketHashName;

  @override
  _BuildItemSellState createState() => _BuildItemSellState();
}

class _BuildItemSellState extends State<BuildItemSell> {
  final SellListModel _model = SellListModel();

  @override
  void initState() {
    super.initState();
    _model.marketHashName = widget.marketHashName;
  }

  @override
  void didUpdateWidget(covariant BuildItemSell oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 监听父组件的数据变化，响应刷新
    if (_model.marketHashName != widget.marketHashName) {
      _model.marketHashName = widget.marketHashName;
      _model.list.clear();
      _model.initData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Row(
        //   children: [
        //     SellPriceFilter(
        //       onChanged: (value) {
        //         _model.sort = value ?? 0;
        //         _model.refreshController.requestRefresh();
        //       },
        //     ),
        //     // SellAbrasionFilter(
        //     //   onChanged: (value) {
        //     //     print(value);
        //     //   },
        //     // ),
        //     const Spacer(),
        //     IconButton(
        //       icon: IconFont(
        //         IconNames.icon_bianzu,
        //         size: 16,
        //       ),
        //       onPressed: () {},
        //     ),
        //   ],
        // ),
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
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          itemCount: _model.list.length,
          separatorBuilder: (context, index) => const Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Market item = _model.list[index];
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

  Widget buildNode(BuildContext context, Market item) {
    return InkWell(
      onTap: () {
        NavigatorUtils.push(
          context,
          SecondaryDetailsRoute(goodsId: item.id, fromMarket: true),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: [
                    // 物品图
                    SizedBox(
                      height: 74,
                      width: 103,
                      child: AccessoryImage(
                        url: item.showIconUrl,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(6)),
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
                              '￥' + item.price.toString(),
                              style: const TextStyle(
                                color: Color(0xFFFFBB34),
                                fontSize: 17,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              SizedBox(
                                // margin: const EdgeInsets.only(
                                //   left: 10,
                                //   right: 5,
                                // ),
                                width: 20,
                                height: 20,
                                child: ClipOval(
                                  child: NetImage(
                                    fit: BoxFit.cover,
                                    placeholder: Assets.images.my.defaultAvatar,
                                    url: item.userAvatar.toString(),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Text(item.userName.toString()),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
                itemOperationButton(
                  item.accountId,
                  item,
                ),
              ],
            ),
            // 磨损印花信息
            AccessoryAbrasionSticker(
              exteriorValue: item.exteriorValue,
              stickerJson: item.stickerJson.toList(),
            ),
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

  _presentConfigBuyErrDialog(BuildContext context, String title) {
    AppDialog(
      title: '购买失败',
      contentWidgets: [
        Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
          ),
        )
      ],
      delayed: AppDialog.defaultDelay,
      actions: [
        // AppDialogAction.cancel(
        //   title: '关闭',
        //   onTap: () {
        //     Navigator.pop(context, false);
        //   },
        // ),
        AppDialogAction.confirm(
          title: '确定',
          onTap: () {
            Navigator.pop(context, false);
            // NavigatorUtils.push(
            //   context,
            //   BuyLogPageRoute(
            //     orderFilterType: OrderStatusEnum.none,
            //   ),
            // );
          },
        ),
      ],
    ).present(context);
  }

  /// 物品状态
  Widget itemOperationButton(int? accountId, Market item) {
    var _userModel = Provider.of<UserModel>(context).isMe(accountId);


    final _confirmActionContent =
    BehaviorSubject<Widget>.seeded(AppDialogAction.buildConfirmWidget(title: '发起报价'));


    if (!_userModel) {
      return YellowButtonWidget(
        text: '购买',
        width: 50,
        height: 30,
        onPressed: () async {
          bool valid = await RequirementLocalChecker.exclude(context,
              items: [RequirementItem.shop]).check();
          if (!valid) {
            return;
          }
          openPayView(
            context: context,
            amount: item.price.toString(),
            onPay: (String payType) async {
              Navigator.of(context).pop();
              var ret =
                  await buyMarket(context, payType: payType, marketId: item.id);
              if (ret != null && ret.code == 0) {
                _model.refresh();
                AppDialog(
                  title: '支付成功',
                  contentWidgets: [
                    const Center(
                      child: Text(
                        '向卖家发起报价，卖家接受报价后饰品直接到达你的Steam库存，无需再确认收货和取回。',
                        textAlign: TextAlign.center,
                      ),
                    )
                  ],
                  actions: [
                    AppDialogAction.confirm(
                      dynamicContent: _confirmActionContent,
                      onTap: () async {
                        try {
                          _confirmActionContent.add(AppDialogAction.buildLoadingWidget());


                          final api = getOpenapi().getMarketApi();
                          Response<PackBool> resp = await api.confirmTrade(
                            confirmTrade:
                                ConfirmTrade((b) => b..orderId = ret.data),
                          );

                          _confirmActionContent.add(AppDialogAction.buildConfirmWidget());


                          // 前端发送报价：需要获取订单id、对方steamid、对方交易链接、双方Assets，
                          // Order demo = Order();
                          // List<SteamAsset> meAssets = <SteamAsset>[];
                          // List<SteamAsset> themAssets = <SteamAsset>[];
                          // bool rs = await SteamUtils.sendSteamTradeOffer(demo.senderTradeUrl!,demo.senderSteamId,meAssets,themAssets);
                          Navigator.pop(context, false);
                          final valid = await RequirementResponseChecker.steam(
                                  context,
                                  response: resp)
                              .check();
                          if (!valid) {
                            return;
                          }
                          if (resp.statusCode == 200 && resp.data!.code == 0) {
                            AppDialog(
                              title: '报价发送成功',
                              contentWidgets: [
                                const Center(
                                  child: Text(
                                    '请等待卖家回应报价，后续无需再确认。',
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              ],
                              actions: [
                                AppDialogAction.cancel(
                                  title: '关闭',
                                  onTap: () {
                                    Navigator.pop(context, false);
                                  },
                                ),
                                AppDialogAction.confirm(
                                  title: '查看订单',
                                  onTap: () {
                                    Navigator.pop(context, false);
                                    NavigatorUtils.push(
                                      context,
                                      BuyLogPageRoute(
                                        orderBySell: false,
                                        orderFilterType: OrderStatusEnum.none,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ).present(context);
                          } else {
                            Navigator.pop(context);
                            toastInfo(resp.data!.msg.toString());
                          }
                        } catch (e) {
                          Navigator.pop(context, false);
                          AppDialog(
                            title: '购买失败',
                            contentWidgets: [
                              const Center(
                                child: Text(
                                  '请前往购买记录查看订单失败原因，支付金额已原路退回。',
                                  textAlign: TextAlign.center,
                                ),
                              )
                            ],
                            actions: [
                              AppDialogAction.cancel(
                                title: '关闭',
                                onTap: () {
                                  Navigator.pop(context, false);
                                },
                              ),
                              AppDialogAction.confirm(
                                title: '查看订单',
                                onTap: () {
                                  Navigator.pop(context, false);
                                  NavigatorUtils.push(
                                    context,
                                    BuyLogPageRoute(
                                      orderBySell: false,
                                      orderFilterType: OrderStatusEnum.none,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ).present(context);
                        }
                      },
                    ),
                  ],
                ).present(context);
              } else {
                toastInfo(ret!.msg.toString());
              }
            },
          );
        },
      );
    } else {
      return YellowButtonWidget(
          text: '改价',
          width: 50,
          height: 30,
          onPressed: () async {
            bool valid = await RequirementLocalChecker.exclude(context,
                items: [RequirementItem.shop]).check();
            if (!valid) {
              return;
            }
            final route = StocksManagerPageRoute(
                defaultTab: StocksManagerPageTab.selling);
            NavigatorUtils.push(context, route);
          });
    }
  }
}
