import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/widgets/my_wrap.dart';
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
    return MyWrap.sellScaffold(context, SafeArea(
        child: Container(
        ),
      ),
    );
  }

}
