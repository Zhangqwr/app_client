import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class WantLogPage extends StatefulWidget {
  WantLogPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantLogPageState createState() => _WantLogPageState();
}

class _WantLogPageState extends State<WantLogPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("饰品交易"),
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
