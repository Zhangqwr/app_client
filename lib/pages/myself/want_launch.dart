import 'package:app_client/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class WantLaunchPage extends StatefulWidget {
  WantLaunchPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantLaunchPageState createState() => _WantLaunchPageState();
}

class _WantLaunchPageState extends State<WantLaunchPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();


  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return MyWrap.wantScaffold(context, SafeArea(
      child: Container(
      ),
    ),
    );
  }

}
