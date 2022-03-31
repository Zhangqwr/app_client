import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/api/server_error_code.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/dialog/app_dialog.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellow_button.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WantDetailModel extends ViewStateRefreshListModel<Order> {
  /// 物品id
  String? wantedId;

  @override
  Future<List<Order>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getOrderApi();
    Response<PageOrder> resp = await api.wantedOrderLog(
        wantedId: wantedId, page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class WantDetail extends StatefulWidget {
  const WantDetail({Key? key, required this.item}) : super(key: key);

  final Wanted item;

  @override
  State<WantDetail> createState() => _WantDetailState();
}

class _WantDetailState extends State<WantDetail> {
  WantDetailModel model = WantDetailModel();

  @override
  void initState() {
    model.wantedId = widget.item.wantedId.toString();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 300,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: ExactAssetImage(Assets.images.accessoryBg.path),
              fit: BoxFit.fill,
            ),
          ),
          child: _buildContent(),
        ),
        Expanded(
          child: Container(
            height: MediaQuery.of(context).size.height,
            color: Colors.white,
            child: Column(
              children: [
                _buildSliverContent(),
                Expanded(
                  child: _buildSliverList(),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 20,
                    left: 15,
                    right: 15,
                  ),
                  child: widget.item.status == 1 || widget.item.status == 3
                      ? YellowButtonWidget(
                          text: S.of(context).terminationWant,
                          width: double.infinity,
                          textColor: '#FFFFFF',
                          backgroundColor: '#F4443E',
                          onPressed: () {
                            AppDialog(
                              title: S.of(context).terminationWant,
                              contentWidgets: [
                                Center(
                                    child: Column(children: [
                                  Text(S.of(context).endWantingToolTips(
                                      widget.item.totalNum ?? 0,
                                      widget.item.finishNum ?? 0)),
                                  RichText(
                                      text: TextSpan(
                                          text: S
                                              .of(context)
                                              .estimatedUnfreezingBalance,
                                          style: const TextStyle(
                                              color: Color(0xff333333)),
                                          children: [
                                        TextSpan(
                                            text:
                                                '${widget.item.unitPrice!.toInt() * widget.item.remainNum!.toInt()}'
                                                    .insertSymbolAtStart(),
                                            style: const TextStyle(
                                                color:
                                                    AppColors.primaryYellow)),
                                      ]))
                                ]))
                              ],
                              actions: [
                                AppDialogAction.cancel(
                                  title: S.of(context).commonBtnTitleBack,
                                  onTap: () {
                                    Navigator.pop(context, false);
                                  },
                                ),
                                AppDialogAction.confirm(
                                  title: S.of(context).confirmTermination,
                                  onTap: () async {
                                    // 确认终止
                                    final api = BaseNetWork.instance.openapi
                                        .getWantedApi();
                                    Response<PackBool> resp =
                                        await api.cancelWanted(
                                      wantedCancelParams: WantedCancelParams(
                                          (b) => b..wantedId = widget.item.id),
                                    );
                                    if (resp.statusCode == 200 &&
                                        resp.data!.code == 0) {
                                      toastInfo(S
                                          .of(context)
                                          .wantHadEndBalanceHadThaw);
                                      NavigatorUtils.push(
                                          context,
                                          WantTabsPageRoute(
                                              defaultTab:
                                                  WantTabsPageTab.launch));
                                    } else {
                                      Navigator.of(context).pop();
                                      toastInfo(resp.data!.msg.toString());
                                    }
                                    if (resp.data!.code ==
                                        ServerErrorCode.wantBuyHand) {
                                      Navigator.pop(context, false);
                                      AppDialog(
                                        title: S.of(context).terminationWant,
                                        contentWidgets: [
                                          Center(
                                            child: Text(
                                              S
                                                  .of(context)
                                                  .hadWantingNoNewWanting,
                                              textAlign: TextAlign.center,
                                            ),
                                          )
                                        ],
                                        actions: [
                                          AppDialogAction.confirm(
                                            title: S
                                                .of(context)
                                                .commonBtnTitleSure,
                                            onTap: () {
                                              Navigator.pop(context, false);
                                            },
                                          ),
                                        ],
                                      ).present(context);
                                    }
                                  },
                                ),
                              ],
                            ).present(context);
                          },
                        )
                      : const Text(''),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // 大图部分
  Widget _buildContent() {
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          AppBar(
            elevation: 0,
            leading: IconButton(
              color: AppColors.colorFFF,
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            backgroundColor: Colors.transparent,
          ),
          // 物品图
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: 40),
              alignment: Alignment.center,
              child: NetImage(
                height: 200,
                url: SteamUtils.buildImage(
                  withToken: widget.item.itemIcon.toString(),
                ),
              ),
            ),
          ),
          // 圆角白线
          SizedBox(
            height: 10,
            child: Stack(
              children: <Widget>[
                Positioned(
                  bottom: 0.0,
                  child: Container(
                    height: 10,
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(
                      color: AppColors.colorFFF,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 物品信息
  Widget _buildSliverContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 5),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${widget.item.itemName}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.color333,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 10),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 14, color: AppColors.color666),
              children: [
                TextSpan(
                  text:
                      '${widget.item.unitPrice?..toStringAsFixed(2).insertSymbolAtStart()}',
                  style: const TextStyle(color: AppColors.primaryYellow),
                ),
                TextSpan(
                    text:
                        '（${S.of(context).currentHighest}：${widget.item.item!.maxWantedPrice?.toStringAsFixed(2).insertSymbolAtStart()}）'),
              ],
            ),
          ),
        ),
        Padding(
          padding:
              const EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: widget.item.createTime.formattedByYYYYMMDDHHMMSS,
                      style: const TextStyle(
                        color: AppColors.color666,
                      ),
                    ),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  style:
                      const TextStyle(fontSize: 14, color: AppColors.color666),
                  children: [
                    statue(widget.item),
                    TextSpan(
                        text:
                            '（${widget.item.finishNum}/${widget.item.totalNum}）'),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 分割线
        const Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
      ],
    );
  }

  // 求购订单列表
  Widget _buildSliverList() {
    return Scaffold(
      body: ProviderWidget<WantDetailModel>(
        builder: buildBody,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBody(context, model, null),
      ),
    );
  }

  Widget buildBody(BuildContext context, WantDetailModel model, Widget? child) {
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
                //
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
    );
  }

  Widget buildNode(BuildContext context, Order item) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
      ),
      child: Row(
        children: [
          /// 物品图
          SizedBox(
            height: 59,
            width: 88,
            child: AccessorySimpleCover(
              url: SteamUtils.buildImage(
                withToken: item.itemIcon ?? item.itemIcon ?? '',
              ),
              rarityColor: item.itemSnap!.rarity,
              borderRadius: const BorderRadius.all(Radius.circular(6)),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 第一行:卖家、时间
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                        left: 10,
                        right: 5,
                      ),
                      width: 17,
                      height: 17,
                      child: ClipOval(
                        child: NetImage(
                          fit: BoxFit.cover,
                          placeholder: Assets.images.my.defaultAvatar,
                          url: item.sellerAvatar.toString(),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '${item.sellerName}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    Text(
                      item.createTime.formattedByYYYYMMDDHHMM,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),

                /// 状态
                itemStatus(item)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget itemStatus(Order item) {
    // orderStatus	int	订单状态（1：待支付；2：待发货；3：待收货；4：已完成；5：发货失败；6：超时；7：待确认发起报价；）
    // refundStatus	int	退款状态（1：无需退款；2：待退款；3：已退款；4：退款失败；）
    if (item.orderStatus == 5 && item.refundStatus == 3) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 10),
        child: Text(
          S.current.wantStopCompensateProvide,
          style: const TextStyle(fontSize: 12, color: AppColors.alarmRed),
        ),
      );
    } else if (item.orderStatus == 4 && item.refundStatus == 1) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 10),
        child: Text(
          S.current.wantSuc,
          style: const TextStyle(fontSize: 12, color: AppColors.okGreen),
        ),
      );
    } else if (item.orderStatus == 2) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 10),
        child: Text(
          S.current.waitSend,
          style: const TextStyle(fontSize: 12, color: AppColors.primaryYellow),
        ),
      );
    } else if (item.orderStatus == 3) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 10),
        child: Text(
          S.current.waitReceive,
          style: const TextStyle(fontSize: 12, color: AppColors.primaryYellow),
        ),
      );
    } else if (item.orderStatus == 5) {
      return Padding(
        padding: const EdgeInsets.only(top: 6, left: 10),
        child: Text(
          S.current.sendError,
          style: const TextStyle(fontSize: 12, color: AppColors.alarmRed),
        ),
      );
    } else {
      return Row();
    }
  }
}

TextSpan statue(Wanted item) {
  // 状态（1：有效；2：无效；3：待完成；4：完成；5：已取消；）
  switch (item.status) {
    case 2:
      return TextSpan(
        text: S.current.invalidWant,
        style: const TextStyle(color: AppColors.alarmRed),
      );
    case 4:
      return TextSpan(
        text: S.current.wantSuc,
        style: const TextStyle(color: AppColors.okGreen),
      );
    case 5:
      return TextSpan(
        text: S.current.terminationWant,
        style: const TextStyle(color: AppColors.alarmRed),
      );
    default:
      return TextSpan(
        text: S.current.wanting,
        style: const TextStyle(color: AppColors.color666),
      );
  }
}
