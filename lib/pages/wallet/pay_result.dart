import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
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

    return SliverAppBar(
      title: Container(
          margin: const EdgeInsets.only(right: 15),
          alignment: Alignment.center,
          child:
              const Text("Prompt Pay", style: TextStyle(color: Colors.white))),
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
              Container(
                color: Colors.transparent,
                height: navHeight,
              ),
              Container(
                  width: MediaQuery.of(context).size.width * 0.7,
                  height: headerHeight,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 50,
                          child: IconFont(
                            IconNames.icon_success,
                            colors: ['#ffffff', '#FF6B10'],
                            size: 50,
                          ),
                        ),
                        Container(
                            height: 60,
                            width: 180,
                            margin: EdgeInsets.only(left: 10),
                            child: Column(children: [
                              Container(
                                alignment: Alignment.centerLeft,
                                width: double.infinity,
                                margin: const EdgeInsets.only(top: 0),
                                child: SelectableText(S.current.walletOrderRecharge+S.current.success+"!",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 18)),
                              ),
                              Container(
                                alignment: Alignment.centerLeft,
                                width: double.infinity,
                                margin: const EdgeInsets.only(top: 5),
                                child: Text(S.current.pleaseGotoWalletCheck,
                                    textAlign: TextAlign.center,
                                    style:
                                        const TextStyle(color: Colors.white)),
                              ),
                            ])),
                      ])),
              Container(),
            ],
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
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
            margin: const EdgeInsets.only(left: 15, right: 15, bottom: 50),
            // transform: Matrix4.translationValues(0,-20,0),
            padding: const EdgeInsets.only(left: 15, right: 15),
            color: Colors.white,
            child: Column(children: [
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 0),
                child: Text(
                    (widget.rechargeInfo!.amount + widget.rechargeInfo!.fee)
                        .toString()
                        .insertSymbolAtStart(
                            currency: widget.rechargeInfo!.currency),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black, fontSize: 25)),
              ),
              Container(
                margin: const EdgeInsets.only(top: 0),
                child: Text(
                    S.current.totalToPay +
                        (widget.rechargeInfo!.amount + widget.rechargeInfo!.fee)
                            .toString()
                            .insertSymbolAtStart(
                                currency: widget.rechargeInfo!.currency) +
                        "\n"+ S.current.noFeeInPromotionPeriod,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
              Container(
                  padding: EdgeInsets.only(top: 5, bottom: 5),
                  child: const DashedDivider(
                    color: Colors.grey,
                    dashWidth: 3,
                  )),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10),
                child: Text(
                    S.current.serviceCharge+":" +
                        (widget.rechargeInfo!.fee)
                            .toString()
                            .insertSymbolAtStart(
                                currency: widget.rechargeInfo!.currency),
                    textAlign: TextAlign.left,
                    style: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10),
                child: Text(
                    S.current.orderTime+":" +
                        widget
                            .rechargeInfo!.createTime.formattedDotByYYYYMDDHHMM,
                    textAlign: TextAlign.left,
                    style: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                child: Text(
                    S.current.payType+":" + payTypeTexts[widget.rechargeInfo!.payType!],
                    textAlign: TextAlign.left,
                    style: TextStyle(color: Colors.grey, fontSize: 15)),
              ),
            ])));
  }

  Widget _buildBtn(BuildContext context) {
    return SliverToBoxAdapter(
        child: BtnCustomWidget(
      title: S.current.commonBtnTitleConfirm,
      titleSize: 14,
      titleColor: AppColors.colorFFF,
      minHeight: 40,
      onPressed: () {
        NavigatorUtils.goBack(context);
      },
    ));
  }
}
