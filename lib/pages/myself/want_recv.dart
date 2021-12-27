import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class WantRecvPage extends StatefulWidget {
  WantRecvPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantRecvPageState createState() => _WantRecvPageState();
}

class _WantRecvPageState extends State<WantRecvPage> {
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
