import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class SellsPage extends StatefulWidget {
  const SellsPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _SellsPageState createState() => _SellsPageState();
}

class _SellsPageState extends State<SellsPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return MyWrap.sellScaffold(
      context,
      SafeArea(
        child: Container(),
      ),
    );
  }
}
