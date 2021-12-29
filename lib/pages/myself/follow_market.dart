import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class FollowMarketPage extends StatefulWidget {
  FollowMarketPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _FollowMarketPageState createState() => _FollowMarketPageState();
}

class _FollowMarketPageState extends State<FollowMarketPage> {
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
          title: Row(
              children: <Widget>[
                MaterialButton(
                  child: Text('关注商品'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
                MaterialButton(
                  child: Text('关注物品'),
                  onPressed: () {
                    NavigatorUtils.pushNamed(context, RouteName.mySettings);
                  },
                ),
              ]
          )

      ),
      body: SafeArea(
        child: Container(
        ),
      ),
    );
  }

}
