import 'package:app_client/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';


class SellingPage extends StatefulWidget {
  SellingPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SellingPageState createState() => _SellingPageState();
}

class _SellingPageState extends State<SellingPage> {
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
