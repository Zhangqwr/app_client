import 'package:flutter/material.dart';

class HypermarketPage extends StatefulWidget {
  HypermarketPage({Key? key}) : super(key: key);

  @override
  _HypermarketPageState createState() => _HypermarketPageState();
}

class _HypermarketPageState extends State<HypermarketPage> with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('初始化商城');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('商城'),
      ),
      body: Container(),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}