import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class FollowClassPage extends StatefulWidget {
  FollowClassPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _FollowClassPageState createState() => _FollowClassPageState();
}

class _FollowClassPageState extends State<FollowClassPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("我的钱包"),
        centerTitle: true,
        backgroundColor: AppColors.appBackground,
      ),
      body: SafeArea(
        child: Container(
        ),
      ),
    );
  }

}
