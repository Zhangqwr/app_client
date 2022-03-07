import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/main.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/model_extension/extension_market.dart';
import 'package:cs2go_app/models/model_extension/extension_seller.dart';
import 'package:cs2go_app/pages/myself/follow_market.dart';
import 'package:cs2go_app/provider/global.p.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/slivers.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:provider/provider.dart';

class SecondaryDetails extends StatefulWidget {
  int goodsId;

  SecondaryDetails({Key? key, required this.goodsId}) : super(key: key);

  @override
  State<SecondaryDetails> createState() => _SecondaryDetailsState();
}

class _SecondaryDetailsState extends State<SecondaryDetails> {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  // 饰品信息
  late Market model;

  // 卖家信息
  Seller? sellerMsg;

  @override
  void initState() {
    super.initState();
    _calculation = _initPageData();

    // 刷新收藏的饰品列表
    overallFollowMarketModel.refresh();
  }

  Future<void> _initPageData() async {
    if (widget.goodsId <= 0) {
      throw ErrorCustomInit('无效饰品');
    }

    // 解析饰品详情
    final respGoods =
        await getOpenapi().getMarketApi().marketInfo(id: widget.goodsId);
    if (respGoods.statusCode == 200 && respGoods.data!.code == 0) {
      final result = respGoods.data?.data;
      if (result != null && result.id > 0) {
        model = result;
      } else {
        throw ErrorCustomInit('无效饰品');
      }
    } else {
      throw ErrorCustomInit('无效饰品');
    }

    // 解析商家详情(解析不到卖家，不展示错误)
    final sellerId = model.accountId;
    if (sellerId != null && sellerId > 0) {
      try {
        final respSellerInfo =
            await getOpenapi().getAccountApi().sellerInfo(sellerId: sellerId);
        final result = respSellerInfo.data?.data;
        if (result != null && result.id > 0) {
          sellerMsg = result;
        }
      } catch (e) {
        Flog('获取不到卖家信息$e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBarTextColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarTextColor,
        elevation: 0,
        title: const Text('饰品详情'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return showPlaceholderLoading();
          } else {
            if (snapshot.hasError) {
              if (snapshot.error is ErrorCustomInit) {
                final error = snapshot.error as ErrorCustomInit;
                return showPlaceholderInvalidData(showText: error.message);
              }
              return showPlaceholderError(onTap: () {
                setState(() {
                  _calculation = _initPageData();
                });
              });
            } else {
              return _buildContent();
            }
          }
        },
      ),
    );
  }

  // 内容
  Widget _buildContent() {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              // 封面
              singleSliverWidget(coverWidget()),
              // 基础信息
              singleSliverWidget(_buildBasicsWidget()),
              singleSliverWidget(_buildDividerWidget()),
              // 印花
              if (model.hadSticker) singleSliverWidget(_buildStickersWidget()),
              if (model.hadSticker) singleSliverWidget(_buildDividerWidget()),
              // 卖家
              if (sellerMsg != null) singleSliverWidget(_buildSellerWidget()),
              if (sellerMsg != null) singleSliverWidget(_buildDividerWidget()),

              // 附加信息
              ..._buildAdditionalWidget(),
              // 来源
              // singleSliverWidget(_buildSourceWidget()),
              // singleSliverWidget(_buildDividerWidget()),
            ],
          ),
        ),
        // 底部工具栏
        _buildBottomActionWidget()
      ],
    );
  }

  // 顶部封面组件
  Widget coverWidget() {
    return AspectRatio(
      aspectRatio: 100 / 65.6, // 横纵比(小图)
      // aspectRatio: 100 / 113.86, // 横纵比(大图)
      child: Container(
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
                    withToken: model.iconUrlLarge ?? model.iconUrl ?? ''),
              ),
            ),
            // 屏蔽解析功能
            // Positioned(
            //     top: 8,
            //     left: 8,
            //     child: GestureDetector(
            //         onTap: () {
            //           Flog('解析');
            //         },
            //         child: Container(
            //           decoration: BoxDecoration(
            //             color: AppColors.fromHex('#000000', alpha: 0.5),
            //             borderRadius: BorderRadius.all(Radius.circular(2)),
            //           ),
            //           padding:
            //               EdgeInsets.symmetric(vertical: 4, horizontal: 15),
            //           child: Text(
            //             '解析',
            //             style: TextStyle(fontSize: 11, color: Colors.white),
            //           ),
            //         ))),
            if (model.hadSticker)
              Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: model.stickerJson
                        .map((p0) => coverDecalsWidget(p0))
                        .toList(),
                  ))
          ],
        ),
      ),
    );
  }

  // 封面组件内的贴纸Item
  Widget coverDecalsWidget(SteamInventorySticker sticker) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50), //圆角度数
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              color: AppColors.fromHex('#FFFFFF', alpha: 0.3),
              child: Text(
                '${sticker.wear ?? 0}%',
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ),
          Gaps.vGap4,
          SizedBox(
            width: 30,
            height: 30,
            child: NetImage(url: sticker.img ?? ''),
          )
        ],
      ),
    );
  }

  // 构建基础信息视图
  Widget _buildBasicsWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 名称
          Text(
            model.name ?? '',
            style: TextStyle(
                fontWeight: fontWeightBold,
                fontSize: 15,
                color: AppColors.fromHex('#333333')),
          ),
          Gaps.vGap4,
          // 隐秘等
          // 名称标签
          if (model.fraudWarnings != null)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.fromHex('#F4F4F4', alpha: 1.0),
                borderRadius: const BorderRadius.all(Radius.circular(2)),
              ),
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Text(
                '名称标签：“${model.fraudWarnings}”',
                style: TextStyle(
                    fontSize: 11, color: AppColors.fromHex('#515151')),
              ),
            ),
          Gaps.vGap4,
          // 磨损度
          if (model.hadExterior)
            AccessoryAbrasion(
              value: model.realExteriorValue,
              enableText: true,
            ),
          if (model.hadExterior) Gaps.vGap8,
          // 图案模板
          if (model.hadPaintSeed)
            RichText(
              text: TextSpan(
                style: TextStyle(
                    fontSize: 12, color: AppColors.fromHex('#666666')),
                children: [
                  const TextSpan(text: '图案模板：'),
                  TextSpan(
                    text: model.paintSeed.toString(),
                    style: TextStyle(color: AppColors.fromHex('#333333')),
                  ),
                ],
              ),
            ),
          if (model.hadPaintSeed) Gaps.vGap4,
          // 皮肤编号
          if (model.hadPaintIndex)
            RichText(
              text: TextSpan(
                style: TextStyle(
                    fontSize: 12, color: AppColors.fromHex('#666666')),
                children: [
                  const TextSpan(text: '皮肤编号：'),
                  TextSpan(
                    text: model.paintIndex.toString(),
                    style: TextStyle(color: AppColors.fromHex('#333333')),
                  ),
                ],
              ),
            ),
          if (model.hadPaintIndex) Gaps.vGap4,
        ],
      ),
    );
  }

  // 构建印花列表信息视图
  Widget _buildStickersWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '印花',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: fontWeightBold),
              ),
              // 屏蔽印花刷新功能
              // BtnCustomWidget(
              //   title: '刷新印花',
              //   minWidth: 0,
              //   height: 0,
              //   titleSize: 8,
              //   titleFontWeight: fontWeightMedium,
              //   padding: EdgeInsets.symmetric(vertical: 2, horizontal: 6),
              //   onPressed: () {
              //     Flog('刷新印花');
              //   },
              // ),
            ],
          ),
          Column(
            children: model.stickerJson
                .map((p0) => _buildStickersItemWidget(p0))
                .toList(),
          )
        ],
      ),
    );
  }

  // 构建印花、收藏品列表Item信息视图
  // onTap 点击事件回调
  Widget _buildStickersItemWidget(SteamInventorySticker sticker,
      {GestureTapCallback? onTap}) {
    const double itemHeight = 54;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Container(
              width: 72,
              height: 54,
              color: AppColors.fromHex('#F3F4F4'),
              child: NetImage(url: sticker.img ?? ''),
            ),
            Expanded(
                child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sticker.name ?? '',
                    style: TextStyle(
                        fontWeight: fontWeightBold,
                        fontSize: 12,
                        color: AppColors.fromHex('#333333')),
                  ),
                  Text(
                    '印花磨损：${sticker.wear ?? 0}%',
                    style: TextStyle(
                        fontSize: 8, color: AppColors.fromHex('#666666')),
                  ),
                ],
              ),
            )),
            // Text(
            //   '￥ 8.88',
            //   style: TextStyle(
            //       fontWeight: fontWeightBold,
            //       fontSize: 12,
            //       color: AppColors.primaryYellow),
            // ),
            Gaps.hGap5,
            Icon(Icons.arrow_forward_ios,
                color: AppColors.fromHex('#424242'), size: 15)
          ],
        ),
      ),
    );
  }

  // 构建来源列表Item信息视图
  // onTap 点击事件回调
  Widget _buildSourceItemWidget({GestureTapCallback? onTap}) {
    const double itemHeight = 54;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Container(
              width: 72,
              height: 54,
              color: AppColors.fromHex('#F3F4F4'),
              child: NetImage(url: 'https://via.placeholder.com/90x90'),
            ),
            Expanded(
                child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '印花名称',
                    style: TextStyle(
                        fontWeight: fontWeightBold,
                        fontSize: 12,
                        color: AppColors.fromHex('#333333')),
                  ),
                  Text(
                    '印花磨损',
                    style: TextStyle(
                        fontSize: 8, color: AppColors.fromHex('#666666')),
                  ),
                ],
              ),
            )),
            const Text(
              '￥ 8.88',
              style: TextStyle(
                  fontWeight: fontWeightBold,
                  fontSize: 12,
                  color: AppColors.primaryYellow),
            ),
            Gaps.hGap5,
            Icon(Icons.arrow_forward_ios,
                color: AppColors.fromHex('#424242'), size: 15)
          ],
        ),
      ),
    );
  }

  // 构建印花列表信息视图
  Widget _buildSellerWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '卖家信息',
            style: TextStyle(
                color: Colors.black, fontSize: 13, fontWeight: fontWeightBold),
          ),
          Gaps.vGap10,
          Container(
            padding: const EdgeInsets.all(14),
            color: AppColors.fromHex('#F3F4F4'),
            child: Column(
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: NetImage(
                        width: 18,
                        height: 18,
                        fit: BoxFit.cover,
                        placeholder: Assets.images.my.defaultAvatar,
                        url: 'https://via.placeholder.com/90x90',
                      ),
                    ),
                    Gaps.hGap5,
                    Expanded(
                      child: Text(
                        '卖家名称',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.fromHex('#666666')),
                      ),
                    ),
                    Gaps.hGap5,
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                            fontSize: 12, color: AppColors.fromHex('#666666')),
                        children: [
                          const TextSpan(text: '共售出'),
                          TextSpan(
                            text: ' 测试 ',
                            style: TextStyle(
                                color: AppColors.fromHex('#000000'),
                                fontWeight: fontWeightBold),
                          ),
                          const TextSpan(text: '件'),
                        ],
                      ),
                    ),
                  ],
                ),
                Gaps.vGap10,
                Row(
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.fromHex('#666666')),
                          children: [
                            const TextSpan(text: '7天发货成功率 '),
                            TextSpan(
                              text: sellerMsg?.showDeliverySuccessRateSevenDays,
                              style: TextStyle(
                                  color: AppColors.fromHex('#000000'),
                                  fontWeight: fontWeightBold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gaps.hGap5,
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                            fontSize: 12, color: AppColors.fromHex('#666666')),
                        children: [
                          const TextSpan(text: '7天平均发货时间 '),
                          TextSpan(
                            text: '${sellerMsg?.showDeliveryTimeSevenDays}',
                            style: TextStyle(
                                color: AppColors.fromHex('#000000'),
                                fontWeight: fontWeightBold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gaps.vGap10,
                Row(
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.fromHex('#666666')),
                          children: [
                            const TextSpan(text: '30天发货成功率 '),
                            TextSpan(
                              text:
                                  sellerMsg?.showDeliverySuccessRateThirtyDays,
                              style: TextStyle(
                                  color: AppColors.fromHex('#000000'),
                                  fontWeight: fontWeightBold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gaps.hGap5,
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                            fontSize: 12, color: AppColors.fromHex('#666666')),
                        children: [
                          const TextSpan(text: '30天平均发货时间 '),
                          TextSpan(
                            text: '${sellerMsg?.showDeliveryTimeThirtyDays}',
                            style: TextStyle(
                                color: AppColors.fromHex('#000000'),
                                fontWeight: fontWeightBold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // 构建附加信息视图（外观，简介等）
  List<Widget> _buildAdditionalWidget() {
    List<Widget> widgetsList = [];
    List<Widget> showContentList = [];
    if (model.hadExterior) {
      showContentList.add(RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 12, color: AppColors.fromHex('#666666')),
          children: [
            const TextSpan(text: '外观：'),
            TextSpan(
              text: model.exterior.toString(),
              style: TextStyle(color: AppColors.fromHex('#333333')),
            ),
          ],
        ),
      ));
    }
    String? introduce;
    if (introduce != null) {
      showContentList.add(Gaps.vGap10);
      showContentList.add(Text(
        introduce,
        style: TextStyle(
          color: AppColors.fromHex('#333333'),
          fontSize: 12,
        ),
      ));
    }
    if (showContentList.isNotEmpty) {
      widgetsList.add(singleSliverWidget(Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: showContentList,
        ),
      )));
      widgetsList.add(singleSliverWidget(_buildDividerWidget()));
    }
    return widgetsList;
  }

  // 创建来源视图
  Widget _buildSourceWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: _buildSourceItemWidget(),
    );
  }

  // 创建分割线
  Widget _buildDividerWidget() {
    return Container(
      color: AppColors.appBackground,
      height: 5,
    );
  }

  // 创建底部工作栏
  Widget _buildBottomActionWidget() {
    return Container(
      padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                      fontSize: 12, color: AppColors.fromHex('#666666')),
                  children: [
                    const TextSpan(text: '总价'),
                    const TextSpan(
                      text: '￥',
                      style: TextStyle(
                        color: AppColors.primaryYellow,
                      ),
                    ),
                    TextSpan(
                      text: '${model.price ?? 0}',
                      style: const TextStyle(
                          color: AppColors.primaryYellow,
                          fontSize: 18,
                          fontWeight: fontWeightBold),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: _changeCollectState,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                child: Consumer<FollowMarketModel>(
                  builder: (BuildContext context, value, Widget? child) {
                    bool hadFollow = value.isFollowed(marketId: widget.goodsId);
                    return Column(
                      children: [
                        IconFont(
                          hadFollow
                              ? IconNames.icon_a_stroke_21
                              : IconNames.icon_a_stroke_2,
                          size: 15,
                        ),
                        Text(
                          hadFollow ? '已收藏' : '收藏',
                          style: TextStyle(
                              color: AppColors.fromHex('#626B77'),
                              fontSize: 10),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            BtnCustomWidget(
              title: '购买',
              minWidth: 0,
              height: 0,
              titleSize: 13,
              titleFontWeight: fontWeightMedium,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
              onPressed: () {
                openPayView(
                    context: context,
                    amount: model.price.toString(),
                    OnPay: (String payType) async {
                      var ret = await buyMarket(payType, model.id);
                      if (ret != null) {
                        // 购买成功
                        Navigator.pop(context);
                      } else {
                        // 购买失败
                        toastInfo('购买失败');
                      }
                    });
              },
            ),
          ],
        ),
      ),
    );
  }

  /*
  改变收藏状态
   */
  void _changeCollectState() async {
    GlobalStore.showLoading(context);
    final api = getOpenapi().getMeApi();
    final AddFollowMarket addFollowMarket = AddFollowMarket((m) {
      m.marketId = model.id;
    });
    try {
      Response<PackFollowMarket> resp =
          await api.followMarket(addFollowMarket: addFollowMarket);
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        Flog('执行完收藏操作');
      }
    } catch (e) {
      Flog(e);
    }
    GlobalStore.hideLoading(context);
  }

  /*
  获取百分比(获取的是用1减去之后的百分比)
  molecule 分子
  denominator 分母
   */
  String getPercentage(int? molecule, int? denominator) {
    if (molecule == null ||
        molecule <= 0 ||
        denominator == null ||
        denominator <= 0) {
      return '100%';
    }
    double percentage = (1 - (molecule / denominator)) * 100;
    return '$percentage%';
  }
}
