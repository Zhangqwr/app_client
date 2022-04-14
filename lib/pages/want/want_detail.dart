import 'dart:math';

import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_wanted.dart';
import 'package:cs2go_app/pages/want/want_terminal_mixin.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

/// 求购详情页面
class WantDetail extends StatefulWidget {
  const WantDetail({Key? key, required this.item}) : super(key: key);

  final Wanted item;

  @override
  State<WantDetail> createState() => _WantDetailState();
}

class _WantDetailState extends State<WantDetail> with WantTerminalMixin {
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
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(S.current.purchaseDetails),
      ),
      body: Column(
        children: <Widget>[
          _buildHeadImg(),
          // 基础信息
          _buildBaseContent(),
          Gaps.vGap6,
          Expanded(
            child: _buildSliverList(),
          ),
          if (widget.item.status == 1 || widget.item.status == 3)
            Container(
              decoration: const BoxDecoration(
                  color: AppColors.colorFFF,
                  border: Border(
                      top: BorderSide(
                          width: 0.5, color: AppColors.mainBackground))),
              padding: EdgeInsets.only(
                top: 15,
                bottom: max(20.0, MediaQuery.of(context).padding.bottom),
                left: Dimens.gap15,
                right: Dimens.gap15,
              ),
              child: BtnCustomWidget(
                title: S.of(context).terminationWant,
                minWidth: 0,
                height: 0,
                titleSize: 13,
                backgroundColor: AppColors.alarmRed,
                titleFontWeight: fontWeightMedium,
                titleColor: AppColors.colorFFF,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                onPressed: () {
                  terminalWant(widget.item);
                },
              ),
            ),
        ],
      ),
    );
  }

  // 大图部分
  Widget _buildHeadImg() {
    return AspectRatio(
      aspectRatio: 100 / 65.6, // 横纵比(小图)
      // aspectRatio: 100 / 113.86, // 横纵比(大图)
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                // image: Assets.images.my.backgroundPic,
                image: Assets.images.goods.goodsCoverBgBig,
                fit: BoxFit.cover,
              ),
            ),
            child: NetImage(
              url: SteamUtils.buildImage(
                withToken: widget.item.itemIcon.toString(),
              ),
            ),
          ),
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
          )
        ],
      ),
    );
  }

  // 物品信息
  Widget _buildBaseContent() {
    return Container(
      color: AppColors.colorFFF,
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${widget.item.itemName}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.color333,
                  ),
                ),
              ],
            ),
          ),
          Gaps.vGap10,
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 11, color: AppColors.color666),
              children: [
                TextSpan(
                  text:
                      '${widget.item.unitPrice?.toStringAsFixed(2).insertSymbolAtStart()}',
                  style: const TextStyle(color: AppColors.primaryYellow),
                ),
                TextSpan(text: '（${widget.item.showMaxWantedPrice}）'),
              ],
            ),
          ),
          Gaps.vGap10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: widget.item.createTime.formattedByYYYYMMDDHHMMSS,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.color666,
                      ),
                    ),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  style:
                      const TextStyle(fontSize: 12, color: AppColors.color666),
                  children: [
                    widget.item.statusShowTextSpan,
                    const TextSpan(text: '（'),
                    ...widget.item.wantNumTextSpan,
                    const TextSpan(text: '）'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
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
    return Container(
      color: AppColors.colorFFF,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          /// 物品图
          SizedBox(
            height: AccessoryImageDimens.h98.h,
            child: AccessorySimpleCover(
              url: SteamUtils.buildImage(
                withToken: item.itemIcon ?? item.itemIcon ?? '',
              ),
              rarityColor: item.itemSnap!.rarity,
              aspectRatio: AccessoryImageDimens.ratio152_98,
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
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.color333),
                      ),
                    ),
                    Text(
                      item.createTime.formattedByYYYYMMDDHHMM,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.color666),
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
