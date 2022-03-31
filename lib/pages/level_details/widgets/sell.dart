import 'dart:async';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/events/modify_price_event.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/stocks/model/selling_inventory.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/event_bus_util.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion_sticker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class SellListModel extends ViewStateRefreshListModel<Market> {
  String? marketHashName;

  /// 0:默认 1：最新上架 2:价格升序 3：价格降序 4：磨损升序 5：磨损降序
  int sort = 0;

  @override
  int get pageSize => 10;

  @override
  Future<List<Market>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMarketApi();
    Response<PageMarket> resp = await api.filterMarket(
        marketHashName: marketHashName,
        orderBy: sort,
        size: pageSize,
        page: pageNum);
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

  /// 监听改价成功通知
  late final StreamSubscription<ModifyPriceEvent> changeStream;

  @override
  void initState() {
    super.initState();
    _model.marketHashName = widget.marketHashName;
    changeStream = eventBusUtil.on((event) async {
      _model.refresh();
    });
  }

  @override
  void dispose() {
    super.dispose();
    changeStream.cancel();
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
        //         IconNames.icon_help2,
        //         size: 16,
        //       ),
        //       onPressed: () {},
        //     ),
        //   ],
        // ),
        Expanded(
          child: Scaffold(
            backgroundColor: AppColors.colorFFF,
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
                              item.price.toString().insertSymbolAtStart(),
                              style: const TextStyle(
                                color: AppColors.primaryYellow,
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

  /// 物品状态
  Widget itemOperationButton(int? accountId, Market item) {
    var isMe = Provider.of<UserModel>(context).isMe(accountId);

    if (!isMe) {
      // 按钮_购买
      return YellowButtonWidget(
        text: S.current.commonBtnTitleBuy,
        width: 50,
        height: 30,
        onPressed: () async {
          startBuyTransaction(
            context,
            amount: item.price.toString(),
            marketId: item.id,
          );
        },
      );
    } else {
      // 按钮_改价
      return YellowButtonWidget(
          text: S.current.commonBtnTitleChangePrice,
          width: 50,
          height: 30,
          onPressed: () async {
            /// TODO: 条件校验
            final route = ModifyPricePageRoute(
              items: [SellingInventory(item)],
            );
            NavigatorUtils.push(context, route);
          });
    }
  }
}
