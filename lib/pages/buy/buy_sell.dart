import 'package:badges/badges.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routeName.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class BuySell extends StatefulWidget {
  BuySell({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _BuySellState createState() => _BuySellState();
}

class _BuySellState extends State<BuySell> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("买/卖"),
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
          child: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            height: 70,
            margin: EdgeInsets.all(10),
            decoration: new BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              image: new DecorationImage(
                image: Assets.images.buy.buyRecord,
                fit: BoxFit.cover,
              ),
            ),
            child: Badge(
              position: new BadgePosition(top: 10, end: 10),
              toAnimate: false,
              shape: BadgeShape.circle,
              borderRadius: BorderRadius.circular(3),
              child: MaterialButton(
                height: double.infinity,
                minWidth: 100,
                onPressed: () {
                  NavigatorUtils.pushNamed(context, RouteName.myWanting);
                },
              ),
            ),
          ),
          Container(
            height: 200.0,
            child: Flex(
              // direction: Axis.vertical,
              direction: Axis.horizontal,
              children: <Widget>[
                Expanded(
                    flex: 1,
                    child: Container(
                      margin: EdgeInsets.all(10),
                      width: double.infinity,
                      decoration: new BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        image: new DecorationImage(
                          image: Assets.images.buy.purchasing,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      child: MaterialButton(
                        height: double.infinity,
                        minWidth: 100,
                        onPressed: () {
                          NavigatorUtils.pushNamed(
                              context, RouteName.myWanting);
                        },
                      ),
                    )),
                Expanded(
                  flex: 1,
                  child: Container(
                    margin: EdgeInsets.all(10),
                    child: Flex(
                      direction: Axis.vertical,
                      // direction: Axis.horizontal,
                      children: <Widget>[
                        Expanded(
                            flex: 1,
                            child: Container(
                                decoration: new BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  image: new DecorationImage(
                                    image: Assets.images.buy.receiveWaiting,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                child: Badge(
                                  position: new BadgePosition(top: 10, end: 10),
                                  toAnimate: false,
                                  shape: BadgeShape.circle,
                                  borderRadius: BorderRadius.circular(3),
                                  child: MaterialButton(
                                    height: 100,
                                    minWidth: double.infinity,
                                    onPressed: () {
                                      NavigatorUtils.pushNamed(
                                          context, RouteName.myWantRecv);
                                    },
                                  ),
                                ))),
                        Expanded(
                            flex: 1,
                            child: Container(
                              decoration: new BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                image: new DecorationImage(
                                  image: Assets.images.buy.purchaseRecord,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              child: MaterialButton(
                                height: 100,
                                minWidth: double.infinity,
                                onPressed: () {
                                  NavigatorUtils.push(
                                      context, WantTabsPageRoute(tabIndex: 1));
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
          Container(
            height: 200.0,
            child: Flex(
              // direction: Axis.vertical,
              direction: Axis.horizontal,
              children: <Widget>[
                Expanded(
                    flex: 1,
                    child: Container(
                      margin: EdgeInsets.all(10),
                      width: double.infinity,
                      decoration: new BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        image: new DecorationImage(
                          image: Assets.images.buy.toSell,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      child: MaterialButton(
                        height: double.infinity,
                        minWidth: 100,
                        onPressed: () {
                          NavigatorUtils.pushNamed(context, RouteName.mySells);
                        },
                      ),
                    )),
                Expanded(
                  flex: 1,
                  child: Container(
                    // height: 400.0,
                    child: Flex(
                      direction: Axis.vertical,
                      // direction: Axis.horizontal,
                      children: <Widget>[
                        Expanded(
                            flex: 1,
                            child: Container(
                                margin: EdgeInsets.all(10),
                                width: double.infinity,
                                decoration: new BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  image: new DecorationImage(
                                    image: Assets.images.buy.sendWaiting,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                                child: Badge(
                                  position: new BadgePosition(top: 10, end: 10),
                                  toAnimate: false,
                                  shape: BadgeShape.circle,
                                  borderRadius: BorderRadius.circular(3),
                                  child: MaterialButton(
                                    height: 100,
                                    minWidth: double.infinity,
                                    onPressed: () {
                                      NavigatorUtils.pushNamed(
                                          context, RouteName.mySellSending);
                                    },
                                  ),
                                ))),
                        Expanded(
                            flex: 1,
                            child: Container(
                              margin: EdgeInsets.all(10),
                              width: double.infinity,
                              decoration: new BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                image: new DecorationImage(
                                  image: Assets.images.buy.selling,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              child: MaterialButton(
                                height: 100,
                                minWidth: double.infinity,
                                onPressed: () {
                                  NavigatorUtils.pushNamed(
                                      context, RouteName.mySelling);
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
