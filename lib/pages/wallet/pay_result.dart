import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/utils/buy_utils.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/divider/dashed_divider.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class PayResultPage extends StatefulWidget {
  const PayResultPage(@QueryParam("rechargeInfo") this.rechargeInfo, {Key? key})
      : super(key: key);

  final Recharge? rechargeInfo;

  @override
  _PayResultPageState createState() => _PayResultPageState();
}

class _PayResultPageState extends State<PayResultPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.mainBackground,
        body: CustomScrollView(
          slivers: <Widget>[
            _buildSliverAppBar(context),
            _buildInfo(context),
            _buildBtn(context)
          ],
        ));
  }

  /// 创建头部组件
  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + duPaddingTop(context);
    double headerHeight = 200;
    double headerBottomHeight = 32; // 底部特殊样式组件高度
    return SliverAppBar(
      centerTitle: true,
      title: Text(getPayTypeText(widget.rechargeInfo!.payType!),
          style: TextStyle(color: Colors.white)),
      leading: const CustomBackButton(lightColor: true),
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerHeight,
      elevation: 5,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: const [StretchMode.zoomBackground],
        background: Container(
          height: headerHeight + navHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: headerHeight - headerBottomHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 对号标识
                        SizedBox(
                          width: 50,
                          height: 50,
                          child: IconFont(
                            IconNames.icon_success,
                            colors: const ['#ffffff', '#FF6B10'],
                            size: 50,
                          ),
                        ),
                        // 充值成功提示
                        Container(
                          margin: const EdgeInsets.only(left: 18),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width - 120,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SelectableText(
                                  S.current.walletOrderRecharge +
                                      S.current.success +
                                      "!",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 18)),
                              Text(S.current.pleaseGotoWalletCheck,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 13)),
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              // 底部特殊样式
              SizedBox(
                height: headerBottomHeight,
                child: Stack(
                  children: [
                    Positioned(
                        top: 0,
                        left: 7,
                        right: 7,
                        height: 10,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            color: AppColors.fromHex('#000000', alpha: 0.27),
                          ),
                        )),
                    Positioned(
                        top: 5,
                        left: Dimens.screenPadding,
                        right: Dimens.screenPadding,
                        bottom: 0,
                        child: Container(
                          color: AppColors.colorFFF,
                          child: Column(
                            children: [
                              Container(
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0x66FF6B10),
                                          Color(0x00FF6B10)
                                        ]),
                                  ))
                            ],
                          ),
                        ))
                  ],
                ),
              ),
            ],
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFFFF6B10), Color(0xFFFD9A30)]),
          ),
        ),
      ),
    );
  }

  /// 信息组件
  Widget _buildInfo(BuildContext context) {
    return SliverToBoxAdapter(
        child: Container(
            margin: const EdgeInsets.only(
                left: Dimens.screenPadding,
                right: Dimens.screenPadding,
                bottom: 40),
            // transform: Matrix4.translationValues(0,-20,0),
            padding:
                const EdgeInsets.only(left: 12, right: 12, top: 0, bottom: 18),
            color: Colors.white,
            child: Column(children: [
              // 金额
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 0),
                child: Text(
                    (widget.rechargeInfo!.amount)
                        .toString()
                        .insertSymbolAtStart(
                            currency: widget.rechargeInfo!.currency),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black, fontSize: 25)),
              ),
              // 介绍
              Container(
                margin: const EdgeInsets.only(top: 0),
                child: Text(
                    S.current.totalToPay +
                        (widget.rechargeInfo!.amount)
                            .toString()
                            .insertSymbolAtStart(
                                currency: widget.rechargeInfo!.currency) +
                        "\n" +
                        ((widget.rechargeInfo!.fee > 0)
                            ? S.current.serviceFee +
                                ":" +
                                widget.rechargeInfo!.fee
                                    .toString()
                                    .insertSymbolAtStart()
                            : S.current.noFeeInPromotionPeriod),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: AppColors.color666, fontSize: 11)),
              ),
              Gaps.vGap12,
              // 分割线
              Container(
                  padding: const EdgeInsets.only(top: 5, bottom: 5),
                  child: DashedDivider(
                    color: AppColors.fromHex('#979797'),
                    dashWidth: 2,
                  )),
              // 手续费
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10),
                child: Text(
                    S.current.serviceCharge +
                        ": " +
                        (widget.rechargeInfo!.fee)
                            .toString()
                            .insertSymbolAtStart(
                                currency: widget.rechargeInfo!.currency),
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                        color: AppColors.color666, fontSize: 13)),
              ),
              // 订单时间
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10),
                child: Text(
                    S.current.orderTime +
                        ": " +
                        widget
                            .rechargeInfo!.createTime.formattedDotByYYYYMDDHHMM,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                        color: AppColors.color666, fontSize: 13)),
              ),
              // 支付方式
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                child: Text(
                    S.current.payType +
                        ": " +
                        getPayTypeText(widget.rechargeInfo!.payType!),
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                        color: AppColors.color666, fontSize: 13)),
              ),
            ])));
  }

  /// 确定按钮
  Widget _buildBtn(BuildContext context) {
    return SliverToBoxAdapter(
        child: Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
      child: BtnCustomWidget(
        title: S.current.commonBtnTitleConfirm,
        titleSize: 15,
        titleColor: AppColors.colorFFF,
        height: 42,
        onPressed: () {
          NavigatorUtils.goBack(context);
        },
      ),
    ));
  }
}
