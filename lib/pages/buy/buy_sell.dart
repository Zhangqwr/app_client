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
              color: Colors.black,
              minWidth: double.infinity,
              onPressed: () { logger.i("MaterialButton"); },
              child: Text('点我'),
            ),
            Container(
              height: 400.0,
              child: Flex(
                // direction: Axis.vertical,
                direction: Axis.horizontal,
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.red,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.yellow,
                    ),
                  ),
                ],
              ),
            ),
            Container(
                height: 120.0,
                child: new Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // 子组件的排列方式为主轴两端对齐
                  children: <Widget>[
                    Expanded(
                        flex: 2,
                        child: Container(
                          color: Colors.blue,
                        )),
                    Expanded(
                        flex: 1,
                        child: Container(
                          color: Colors.red,
                        ))
                  ],
                ))
          ],
        );
  }

}
