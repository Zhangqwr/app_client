import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class IdentificationPage extends StatefulWidget {
  IdentificationPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _IdentificationPageState createState() => _IdentificationPageState();
}

class _IdentificationPageState extends State<IdentificationPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      key: scaffoldKey,
      appBar: AppBar(
        title: Text("实名认证"),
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
