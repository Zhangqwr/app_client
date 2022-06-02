import 'package:badges/badges.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/order/list/buy_order_page.dart';
import 'package:cs2go_app/pages/order/list/buy_order_waiting_receive_page.dart';
import 'package:cs2go_app/pages/order/order_status_enum.dart';
import 'package:cs2go_app/pages/stocks/stocks_manager.dart';
import 'package:cs2go_app/pages/want/want_tabs.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuySell extends StatefulWidget {
  const BuySell({Key? key}) : super(key: key);

  @override
  _BuySellState createState() => _BuySellState();
}

class _BuySellState extends State<BuySell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text("买/卖"),
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
          child: Column(
        children: <Widget>[
          GestureDetector(
            onTap: () {
              NavigatorUtils.pushNamed(context, BuyOrderPage.routeName);
            },
            child: Container(
              width: double.infinity,
              height: 100.h,
              margin: EdgeInsets.only(left: 20.w, right: 20.w, top: 40.h),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                image: DecorationImage(
                  image: Assets.images.buy.buyRecord.toImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
              child: Badge(
                position: const BadgePosition(top: 10, end: 10),
                toAnimate: false,
                shape: BadgeShape.circle,
                borderRadius: BorderRadius.circular(3),
                child: Container(
                  height: double.infinity,
                ),
              ),
            ),
          ),
          Container(
            height: 250.h,
            margin: EdgeInsets.only(left: 20.w, right: 20.w),
            child: Flex(
              // direction: Axis.vertical,
              direction: Axis.horizontal,
              children: <Widget>[
                Expanded(
                    flex: 1,
                    child: Container(
                      margin:
                          EdgeInsets.only(right: 10.w, top: 15.h, bottom: 10.h),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        image: DecorationImage(
                          image: Assets.images.buy.purchasing.toImageProvider,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      child: MaterialButton(
                        height: double.infinity,
                        minWidth: double.infinity,
                        onPressed: () {
                          NavigatorUtils.push(
                              context,
                              WantTabsPageRoute(
                                  defaultTab: WantTabsPageTab.launch));
                        },
                      ),
                    )),
                Expanded(
                  flex: 1,
                  child: Container(
                    margin:
                        EdgeInsets.only(left: 20.w, top: 15.h, bottom: 10.h),
                    child: Flex(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      direction: Axis.vertical,
                      children: <Widget>[
                        Expanded(
                            flex: 1,
                            child: Container(
                                margin: EdgeInsets.only(bottom: 5.h),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  image: DecorationImage(
                                    image: Assets.images.buy.receiveWaiting
                                        .toImageProvider,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                child: Badge(
                                  position:
                                      const BadgePosition(top: 10, end: 10),
                                  toAnimate: false,
                                  shape: BadgeShape.circle,
                                  borderRadius: BorderRadius.circular(3),
                                  child: MaterialButton(
                                    height: double.infinity,
                                    minWidth: double.infinity,
                                    onPressed: () {
                                      NavigatorUtils.pushNamed(context,
                                          BuyOrderWaitingReceivePage.routeName);
                                    },
                                  ),
                                ))),
                        Expanded(
                          flex: 1,
                          child: Container(
                            margin: EdgeInsets.only(top: 5.h),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              image: DecorationImage(
                                image: Assets
                                    .images.buy.purchaseRecord.toImageProvider,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                            child: MaterialButton(
                              height: double.infinity,
                              minWidth: double.infinity,
                              onPressed: () {
                                final route = WantTabsPageRoute(
                                    defaultTab: WantTabsPageTab.log);
                                NavigatorUtils.push(context, route);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 250.h,
            margin: EdgeInsets.only(left: 20.w, right: 20.w),
            child: Flex(
              // direction: Axis.vertical,
              direction: Axis.horizontal,
              children: <Widget>[
                Expanded(
                    flex: 1,
                    child: Container(
                      margin:
                          EdgeInsets.only(right: 10.w, top: 15.h, bottom: 10.h),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        image: DecorationImage(
                          image: Assets.images.buy.toSell.toImageProvider,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      child: MaterialButton(
                        height: double.infinity,
                        minWidth: double.infinity,
                        onPressed: () {
                          NavigatorUtils.push(
                              context,
                              StocksManagerPageRoute(
                                  defaultTab: StocksManagerPageTab.stocks));
                        },
                      ),
                    )),
                Expanded(
                  flex: 1,
                  child: Container(
                    margin:
                        EdgeInsets.only(left: 20.w, top: 15.h, bottom: 10.h),
                    child: Flex(
                      direction: Axis.vertical,
                      // direction: Axis.horizontal,
                      children: <Widget>[
                        Expanded(
                            flex: 1,
                            child: Container(
                                margin: EdgeInsets.only(bottom: 5.h),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  image: DecorationImage(
                                    image: Assets
                                        .images.buy.sendWaiting.toImageProvider,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                child: Badge(
                                  position:
                                      const BadgePosition(top: 10, end: 10),
                                  toAnimate: false,
                                  shape: BadgeShape.circle,
                                  borderRadius: BorderRadius.circular(3),
                                  child: MaterialButton(
                                    height: double.infinity,
                                    minWidth: double.infinity,
                                    onPressed: () {
                                      // final route = StocksManagerPageRoute(
                                      //     defaultTab:
                                      //         StocksManagerPageTab.waiting);
                                      // NavigatorUtils.push(context, route);

                                      NavigatorUtils.push(
                                          context,
                                          BuyLogPageRoute(
                                              orderBySell: true,
                                              orderFilterType:
                                                  OrderStatusEnum.waitSend));
                                    },
                                  ),
                                ))),
                        Expanded(
                            flex: 1,
                            child: Container(
                              margin: EdgeInsets.only(top: 5.h),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(10)),
                                image: DecorationImage(
                                  image:
                                      Assets.images.buy.selling.toImageProvider,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              child: MaterialButton(
                                height: double.infinity,
                                minWidth: double.infinity,
                                onPressed: () {
                                  final route = StocksManagerPageRoute(
                                      defaultTab: StocksManagerPageTab.selling);
                                  NavigatorUtils.push(context, route);
                                },
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }
}
