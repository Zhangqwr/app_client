import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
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
    return Column(
          children: <Widget>[
            Container(
              height: 100,
              color: Colors.transparent,
            ),
            MaterialButton(
              height: 100.0,
              color: Colors.brown,
              minWidth: double.infinity,
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.myBuyLog);
              },
              child: Text('我的购买'),
            ),
            Container(
              height: 200.0,
              child: Flex(
                // direction: Axis.vertical,
                direction: Axis.horizontal,
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: MaterialButton(
                      height: double.infinity,
                      color: Colors.cyan,
                      minWidth: 100,
                      onPressed: () {
                        NavigatorUtils.pushNamed(context, RouteName.myWanting);
                      },
                      child: Text('我的求购'),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      // height: 400.0,
                      child: Flex(
                        direction: Axis.vertical,
                        // direction: Axis.horizontal,
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: MaterialButton(
                              height: 100,
                              minWidth: double.infinity,
                              color: Colors.greenAccent,
                              onPressed: () {
                                NavigatorUtils.pushNamed(context, RouteName.myWantRecv);
                              },
                              child: Text('等待收货'),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: MaterialButton(
                              height: 100,
                              minWidth: double.infinity,
                              color: Colors.orange,
                              onPressed: () {
                                NavigatorUtils.pushNamed(context, RouteName.myWantLog);
                              },
                              child: Text('求购记录'),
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
              height: 200.0,
              child: Flex(
                // direction: Axis.vertical,
                direction: Axis.horizontal,
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: MaterialButton(
                      height: double.infinity,
                      color: Colors.blue,
                      minWidth: 100,
                      onPressed: () {
                        NavigatorUtils.pushNamed(context, RouteName.mySells);
                      },
                      child: Text('我要上架'),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      // height: 400.0,
                      child: Flex(
                        direction: Axis.vertical,
                        // direction: Axis.horizontal,
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: MaterialButton(
                              height: 100,
                              minWidth: double.infinity,
                              color: Colors.yellowAccent,
                              onPressed: () {
                                NavigatorUtils.pushNamed(context, RouteName.mySellSending);
                              },
                              child: Text('等待发货'),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: MaterialButton(
                              height: 100,
                              minWidth: double.infinity,
                              color: Colors.redAccent,
                              onPressed: () {
                                NavigatorUtils.pushNamed(context, RouteName.mySelling);
                              },
                              child: Text('在售饰品'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
  }

}
