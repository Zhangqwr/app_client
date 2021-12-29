import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class SellSendingPage extends StatefulWidget {
  SellSendingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SellSendingPageState createState() => _SellSendingPageState();
}

class _SellSendingPageState extends State<SellSendingPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
          centerTitle: false,
          backgroundColor: AppColors.appBackground,
          titleSpacing:0.0,
        title:Container(
          constraints: BoxConstraints(maxHeight: 40),
          child: ListView(
              scrollDirection:Axis.horizontal,
              semanticChildCount:2,
              shrinkWrap: true,
              children: <Widget>[
                MaterialButton(
                  child: Text('在售管理'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
                MaterialButton(
                  child: Text('从Steam上架'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
                MaterialButton(
                  child: Text('等待发货'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
              ]
          ),
        ),
        actions: [
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.mySettings);
              },
              icon: const Icon(Icons.recommend),
            ),
          IconButton(
            onPressed: () {
              NavigatorUtils.pushNamed(context, RouteName.mySettings);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],

      ),
      body: SafeArea(
        child: Container(
        ),
      ),
    );
  }

}
