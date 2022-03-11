import 'package:cs2go_app/widgets/my_wrap.dart';
import 'package:flutter/material.dart';

class SellsPage extends StatefulWidget {
  const SellsPage({Key? key}) : super(key: key);

  @override
  _SellsPageState createState() => _SellsPageState();
}

class _SellsPageState extends State<SellsPage> {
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
